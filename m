Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519430;
	b=h6k7N5iBeYfEKM5FvG2Xoo6ZM7dCI4xMQjjucDgzUZj7NfHNlKxaIZFfua89nOgBSY6N
	 pxjIRj93kc1wjeuqQZwVNSvOB8HzjYBRWzsH7QuPZ2w18oJGcAfbMoniQ0MMNUMqOfGsn
	 E0aLiJn8rnEHFGifrynhxick8FyDY5c9WXBeHOLr5m0vdGupgzhvjY16KfXKiK6fHwRG7
	 I8QV4D/2ANnyWNPFNBIqKRoXF/bywwQonSEWqHtEuYyap/o8j7Hz+/ZkCqZ1uRwGU90y1
	 WHXlhWlrzHdwZHZuVxpLSBcTSg/owRON+AEqOtfwM8mZ8/sK3OZuS/qrRqOMtfTYfJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519430;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jnrqZbwGzKBBFNMgaiNKTPpg2zvzU/t56Htd2GlmC8o=;
	b=fIolWB2Z2BNE9Pw8LVUyT2t4Htl2UyuUXyUXfc/pkhs75caquMbUKNV1SfloiMRp79JJ
	 IUNMXezkzOyKsUIHxsvPNuQ7ZMZ0C3CoIof0Ox2M5sz8FrwTZRcCEkXwAKjUP1m5o3Hjj
	 q9o1FmW1Lmbf1tjg+WUdxJxXmbhwBfJ3oYnLTrzOUqMP1qkpV5zZ/0doF9U3nG0kdnWNd
	 sIRMHRUM6hQ2phmgrd8M76otycA8O/TGIQAhYOEWJ5s5ytZx7UvoMKRzGTrloLiKTCwkN
	 wwHXoo60YYZ8o4bJCoJLPGnkGi5fY2EDsVDnv/4gPLrQXIPXPprJa/iGkDbwtZFFmEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXK8R+dD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7905D606A323;
	Thu, 17 Dec 2026 14:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXK8R+dD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2AD91F00936;
	Thu, 17 Dec 2026 14:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519430;
	bh=jnrqZbwGzKBBFNMgaiNKTPpg2zvzU/t56Htd2GlmC8o=;
	h=From:Date:Subject:To:Cc;
	b=eXK8R+dDZklkeDbBSUEr6i07jmV4XkOt8mTGyBpo9W4dw7zE5LjVKQV/6e3h6XlOZ
	 2O+0qenzWI3KcSNHKT/p/xBy8vBb4JtWnkqLp80LmT9KikhDukHPKJnaKoLXwk6wPX
	 nS9Jsrf3lUNGkpECkgW18pdmc29L+0D+foFPYJ3tYnN8/wUZxWIJ+w0G1JmXPL9qx+
	 KcESZqn+bfVJs7PQvL3YU8O9lsUZ7f7wHkMmQuO12aOy79Z+G7hm2ovPC8OjRgm2XW
	 aJj4llhttNKfYbpTUrgzPB18+e4/YiTO0R0DktC0+7U7NtMey+VemX8Q5wTHUusFj/
	 fvt2Pxy1etiCQ==
From: Joshua Crofts <crofts@kernel.org>
Date: Thu, 17 Dec 2026 15:56:31 +0100
Subject: [PATCH] ALSA: hda: ensure PM runtime autosuspend is enabled on
 rebind
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org>
X-B4-Tracking: v=1; b=H4sIAB74I2sC/yWMQQqEMAxFryJZWzAdUPEq4kLbOBMXrTRWBPHuE
 3X334f3ThBKTAJdcUKinYVjUMCyAPcbw5cMe2Wwla3RYmMk5uDNmLcoWVbSPfNhKrTeu2luPi2
 CumsivZ9uP7wseVrIbXcMrusPMyWlSnkAAAA=
X-Change-ID: 20261217-sound-autosuspend-fix-012ddcbf7381
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 Joshua Crofts <joshua.crofts1@gmail.com>
Cc: linux-pm@vger.kernel.org, linux-sound@vger.kernel.org, 
 German Pacenza <germanp1982@gmail.com>, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797519428; l=3388;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=5oyPQaZawr/yRs6kFdXSXPcbVYW7jUyL77PuC6gpKl8=;
 b=2FKmqPRI7RxV6MDgcUjxn7Xdzi7g8tTwpDVTTbVOUKYDwKHsM+Vabucs5+NfaQSUqA1Yp86Ol
 Q0sfgLMlWTKB99QYBSfZN8xJNMijG1HoYH8KzXfGN7vT1zXH5eKLwi4
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

Since commit d1706f9da9f4 ("PM: runtime: call
pm_runtime_dont_use_autosuspend() on reinit()"), driver core disables
autosuspend on driver exit (unbind or probe failure).

For HD-audio codecs, autosuspend is configured by the controller via
snd_hda_codec_set_power_save(), not in the codec driver's probe() callback.
When a codec driver is independently unbound and rebound (for example via
sysfs reconfig), snd_hda_codec_cleanup_for_unbind() calls
pm_runtime_disable() so pm_runtime_reinit() clears use_autosuspend, and
snd_hda_codec_register() later re-enables runtime PM without re-enabling
autosuspend.

As a result, pm_runtime_put_autosuspend() suspends the codec immediately
on every PCM close instead of waiting for the configured autosuspend
delay, causing repeated resume delays during PCM probing (e.g. ~10 s
PipeWire/WirePlumber startup delays).

Track whether autosuspend was enabled via snd_hda_codec_set_power_save()
and restore pm_runtime_use_autosuspend() in snd_had_codec_register().

Fixes: d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()")
Reported-by: German Pacenza <germanp1982@gmail.com>
Closes: https://lore.kernel.org/all/CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com/
Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 include/sound/hda_codec.h | 1 +
 sound/hda/common/codec.c  | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/include/sound/hda_codec.h b/include/sound/hda_codec.h
index c7f29ad64e02..1a609683950c 100644
--- a/include/sound/hda_codec.h
+++ b/include/sound/hda_codec.h
@@ -253,6 +253,7 @@ struct hda_codec {
 	unsigned int dump_coef:1; /* dump processing coefs in codec proc file */
 	unsigned int power_save_node:1; /* advanced PM for each widget */
 	unsigned int auto_runtime_pm:1; /* enable automatic codec runtime pm */
+	unsigned int use_autosuspend:1; /* restore autosuspend on rebind */
 	unsigned int force_pin_prefix:1; /* Add location prefix */
 	unsigned int link_down_at_suspend:1; /* link down at runtime suspend */
 	unsigned int relaxed_resume:1;	/* don't resume forcibly for jack */
diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
index e367cc1c6e78..296e923fa34f 100644
--- a/sound/hda/common/codec.c
+++ b/sound/hda/common/codec.c
@@ -818,6 +818,10 @@ void snd_hda_codec_register(struct hda_codec *codec)
 		return;
 	if (device_is_registered(hda_codec_dev(codec))) {
 		snd_hda_codec_display_power(codec, true);
+
+		if (codec->use_autosuspend)
+			pm_runtime_use_autosuspend(hda_codec_dev(codec));
+
 		pm_runtime_enable(hda_codec_dev(codec));
 		/* it was powered up in snd_hda_codec_new(), now all done */
 		snd_hda_power_down(codec);
@@ -3447,12 +3451,14 @@ void snd_hda_codec_set_power_save(struct hda_codec *codec, int delay)
 		delay = 3000;
 
 	if (delay > 0) {
+		codec->use_autosuspend = 1;
 		pm_runtime_set_autosuspend_delay(dev, delay);
 		pm_runtime_use_autosuspend(dev);
 		pm_runtime_allow(dev);
 		if (!pm_runtime_suspended(dev))
 			pm_runtime_mark_last_busy(dev);
 	} else {
+		codec->use_autosuspend = 0;
 		pm_runtime_dont_use_autosuspend(dev);
 		pm_runtime_forbid(dev);
 	}

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-sound-autosuspend-fix-012ddcbf7381

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

