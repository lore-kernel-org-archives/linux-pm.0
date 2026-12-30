Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621823;
	b=rNO0l8yXPaoVDRjKXrENrokBTJmUheFaL97zOHd539lihLCPZOSoKzBcheEZ65G2674I
	 Y37AX1aVwls28gLlGtzBpjbPa5+Z8smgQXxfAz5Mo5bTnpSVD7hpMgOwBCroRgMKxZnyP
	 1t5Sle4q6zg9A3mrDfiiAEK8lSAFtBSn9kyu1O9fCRmtKaAtzIGppdK/tvSeN/hN7sTrl
	 zNATud+KVzTnnRqer6oeCHd+RJndnY+z+TvJ0ZbqSsRq33p1WJ6Vpr0nIm87gAXeV//pj
	 PQ1K+wT+jNYO24ObfXfLcknBnd3aujNRyBu43GfGtzmQuIwNacaUa8GOCw/aRpLb2Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621823;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2FsCeaq7tueuR6SKQTQyVbalvcX7J3inrMhmKPECelw=;
	b=obODUB1dNIKKiIDDGBgpkQIOhVo2S6NbqlcjfrplYbUM8IJU7PJlKjlBfpAbITgCQbcC
	 EhwhSA0Xtnjw86R4IJ+GPmMj+sGWpOCNsKwhINgLurshgejHYsSFIf4OXenKK+q/+HlN7
	 sy2k6zEurqfn1oQJlVALiY//bJqkAKhNHNQ2hdWaLI0OEJY8IRoQVN1/9qM0mUMDhMtrE
	 TZ8WTSmQ6o0idtfE8pIyuxPettfF+jUF6l1ME0nePRgeSEJGiZh8rlY7QwkebbP3X7W48
	 aLoeZ6BgrHImsSGo819TNjV9kYN6aku8urlGi5+ZpJEXYNm0jiofi3YfFYP6nDeXfNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYugagFO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 863FD606A691;
	Wed, 30 Dec 2026 09:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aYugagFO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FC661F000E7;
	Wed, 30 Dec 2026 09:10:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621823;
	bh=2FsCeaq7tueuR6SKQTQyVbalvcX7J3inrMhmKPECelw=;
	h=From:Date:Subject:To:Cc;
	b=aYugagFO3D+Aj2SrwWgRffHkje/ktARl2xOd6gMwupis0pGvCjZqPaIuu0ghsVmZy
	 ola/dAPZySjpXk9jVWSqprtiIFnl0WsmBUG9bjIDCVwPoif3lKUa3F/zh0h7WbQgOd
	 Co543yvS68tTUCkdNwJ32X3iTtSunMXw2Eru12tGnTie1cb/8I6o+Pza7xD8XVySkv
	 5KbdnUSBq7OOL0ewVxetPlBJiRnxsif5N5ybKd9iGPxoND2pA/uOdhnEtqMklNYhhJ
	 /UpbiKdm4sd5YlD6OfLWuJ1WgriZPjg5jERuqrTNJSZugb8lrjSPi62CRb0e5IsItM
	 jRDJRdxsURmVg==
From: Joshua Crofts <crofts@kernel.org>
Date: Wed, 30 Dec 2026 10:10:23 +0100
Subject: [PATCH v2] ALSA: hda: ensure PM runtime autosuspend is enabled on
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
Message-Id: <20261230-sound-autosuspend-fix-v2-1-76dce9916fd9@kernel.org>
X-B4-Tracking: v=1; b=H4sIAH7KNGsC/4WNTQ6CMBCFr0JmbQ1TEjCuvIdhQdspVE1LOi3RE
 O5uwQO4e9/L+1mBKTpiuFYrRFocu+ALyFMFehr8SMKZwiBr2aLETnDI3oghp8CZZyraureoURq
 jle2aC0LpzpGKfeze+x9zVg/SaR/bE5PjFOLnOF5wz/37WFCgUGhtq5XRTUu3J0VPr3OII/Tbt
 n0BXvj+fM0AAAA=
X-Change-ID: 20261217-sound-autosuspend-fix-012ddcbf7381
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, 
 Joshua Crofts <joshua.crofts1@gmail.com>
Cc: linux-pm@vger.kernel.org, linux-sound@vger.kernel.org, 
 German Pacenza <germanp1982@gmail.com>, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621826; l=4393;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=2jiiVpMwhsKdZkYlBQsieCsM2bZyfhw5JZIczKN+qzI=;
 b=DB8XPNGtCPgdagofbhcXkMVyNByuFG8hvbmW2F4q9lmF32Qy38cBb/ecz16MsiUg6OpRlsdLp
 NNPZrTr4jRwB0WClOP9MB2UhH4TGxsqmtLF9kQkt7WdhwmgImLAGARF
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
and restore pm_runtime_use_autosuspend() in snd_hda_codec_register().

Fixes: d1706f9da9f4 ("PM: runtime: call pm_runtime_dont_use_autosuspend() on reinit()")
Reported-by: German Pacenza <germanp1982@gmail.com>
Closes: https://lore.kernel.org/all/CAMkDn1mSpwRn8Aggg-rbDh+Ck8YC72g8LvkuMF5738nJBHurGA@mail.gmail.com/
Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
Changes in v2:
- Make use_autosuspend a separate bool to prevent tearing neighbouring
  bitfields (Sashiko)
- Add a mutex to protect power management operations (Sashiko) 
- Fix typo in commit
- Link to v1: https://patch.msgid.link/20261217-sound-autosuspend-fix-v1-1-b1ff6cbdc36e@kernel.org

To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Joshua Crofts <joshua.crofts1@gmail.com>
To: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: linux-sound@vger.kernel.org
---
 include/sound/hda_codec.h |  3 +++
 sound/hda/common/codec.c  | 12 +++++++++++-
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/include/sound/hda_codec.h b/include/sound/hda_codec.h
index c7f29ad64e02..a6fde813af45 100644
--- a/include/sound/hda_codec.h
+++ b/include/sound/hda_codec.h
@@ -262,6 +262,9 @@ struct hda_codec {
 	unsigned int ctl_dev_id:1; /* old control element id build behaviour */
 	unsigned int eld_jack_detect:1;	/* Machine jack-detection by ELD */
 
+	bool use_autosuspend; /* restore autosuspend on rebind */
+	struct mutex pm_mutex;
+
 	unsigned long power_on_acct;
 	unsigned long power_off_acct;
 	unsigned long power_jiffies;
diff --git a/sound/hda/common/codec.c b/sound/hda/common/codec.c
index e367cc1c6e78..e2c30b21f606 100644
--- a/sound/hda/common/codec.c
+++ b/sound/hda/common/codec.c
@@ -818,7 +818,13 @@ void snd_hda_codec_register(struct hda_codec *codec)
 		return;
 	if (device_is_registered(hda_codec_dev(codec))) {
 		snd_hda_codec_display_power(codec, true);
-		pm_runtime_enable(hda_codec_dev(codec));
+
+		scoped_guard(mutex, &codec->pm_mutex) {
+			pm_runtime_enable(hda_codec_dev(codec));
+			if (codec->use_autosuspend)
+				pm_runtime_use_autosuspend(hda_codec_dev(codec));
+		}
+
 		/* it was powered up in snd_hda_codec_new(), now all done */
 		snd_hda_power_down(codec);
 		spin_lock_irq(&bus->core.reg_lock);
@@ -923,6 +929,7 @@ snd_hda_codec_device_init(struct hda_bus *bus, unsigned int codec_addr,
 
 	mutex_init(&codec->spdif_mutex);
 	mutex_init(&codec->control_mutex);
+	mutex_init(&codec->pm_mutex);
 	snd_array_init(&codec->mixers, sizeof(struct hda_nid_item), 32);
 	snd_array_init(&codec->nids, sizeof(struct hda_nid_item), 32);
 	snd_array_init(&codec->init_pins, sizeof(struct hda_pincfg), 16);
@@ -3446,13 +3453,16 @@ void snd_hda_codec_set_power_save(struct hda_codec *codec, int delay)
 	if (delay == 0 && codec->auto_runtime_pm)
 		delay = 3000;
 
+	guard(mutex)(&codec->pm_mutex);
 	if (delay > 0) {
+		codec->use_autosuspend = true;
 		pm_runtime_set_autosuspend_delay(dev, delay);
 		pm_runtime_use_autosuspend(dev);
 		pm_runtime_allow(dev);
 		if (!pm_runtime_suspended(dev))
 			pm_runtime_mark_last_busy(dev);
 	} else {
+		codec->use_autosuspend = false;
 		pm_runtime_dont_use_autosuspend(dev);
 		pm_runtime_forbid(dev);
 	}

---
base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
change-id: 20261217-sound-autosuspend-fix-012ddcbf7381

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

