package com.redapp.app;

import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.media.AudioAttributes;
import android.media.RingtoneManager;
import android.net.Uri;
import android.os.Build;
import androidx.core.app.NotificationCompat;
import com.google.firebase.messaging.FirebaseMessagingService;
import com.google.firebase.messaging.RemoteMessage;
import java.util.Map;

public class CallMessagingService extends FirebaseMessagingService {
  private static final String CHANNEL_ID = "calls";

  @Override
  public void onMessageReceived(RemoteMessage msg) {
    Map<String, String> data = msg.getData();
    if (!"call".equals(data.get("type"))) return;
    String caller = data.get("callerName") != null ? data.get("callerName") : "Incoming call";

    NotificationManager manager = (NotificationManager) getSystemService(Context.NOTIFICATION_SERVICE);
    Uri ringtone = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_RINGTONE);
    if (Build.VERSION.SDK_INT >= 26) {
      NotificationChannel channel = new NotificationChannel(CHANNEL_ID, "Incoming Calls", NotificationManager.IMPORTANCE_HIGH);
      channel.setSound(ringtone, new AudioAttributes.Builder()
          .setUsage(AudioAttributes.USAGE_NOTIFICATION_RINGTONE)
          .setContentType(AudioAttributes.CONTENT_TYPE_SONIC).build());
      channel.enableVibration(true);
      channel.setLockscreenVisibility(android.app.Notification.VISIBILITY_PUBLIC);
      manager.createNotificationChannel(channel);
    }

    Intent open = new Intent(this, MainActivity.class);
    open.setFlags(Intent.FLAG_ACTIVITY_NEW_TASK | Intent.FLAG_ACTIVITY_CLEAR_TOP);
    open.putExtra("callId", data.get("callId"));
    PendingIntent pending = PendingIntent.getActivity(this, 0, open,
        PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_IMMUTABLE);

    NotificationCompat.Builder notification = new NotificationCompat.Builder(this, CHANNEL_ID)
        .setSmallIcon(R.mipmap.ic_launcher)
        .setContentTitle(caller)
        .setContentText("Incoming call")
        .setPriority(NotificationCompat.PRIORITY_MAX)
        .setCategory(NotificationCompat.CATEGORY_CALL)
        .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
        .setSound(ringtone)
        .setFullScreenIntent(pending, true)
        .setContentIntent(pending)
        .setAutoCancel(true)
        .setTimeoutAfter(45000);
    manager.notify(1001, notification.build());
  }
}