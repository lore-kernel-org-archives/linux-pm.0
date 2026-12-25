Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157562;
	b=wl6w9xYInO7njOv1HlhkbAmJbLq8VZI4CxPOzNnqYn11UyEP/dpu/N4DzCRLAG1vLVY0
	 0u6bR46Lym/OrBGr5VveGnz8zdaujdeBCOafYjcsYvg1/GnNjMNtCvWSvw4XsxAEHDJmD
	 kJqZxpB1S+B570jMPNOk5Vm6ascE4gQadqX4kfSRIxd3a2MlfP4/lDOMc5cmpeznmK7eV
	 JPJggH+69XCh5OfPtsT9qTTm81GYPzmb8r8D4UbSmtpOzCIzKVFRuDoLf1iM+4nwfWT9i
	 NLpfNLnB++qpQqZYYp9V5b84e7U5xQrH/ECGKjQ+nAiH2HR3nRtmTGLOn+AaXQZm9SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HDyV67MFIxQ+TM/GxgPL4BXg+XYDTFGotgofKXRw9Tw=;
	b=VlFm9fXjPl2AtXQBlQGo2tZiYjSD0a+IqxNgS+Tg+FkAGseWPZQEXca9iS2ohs8Q7N8q
	 +aOeKaVTBTJPg5YJoGU+xWtIRbV5lomdABOGYEOi1aGmkc9lIkNOS/HMj7V4OaM8jJcQS
	 cfijK7I4kQ/lK0Gqm20bJDmLQH1sp2bYAUl7SbDHMM42Jy/eqqlG6oIIZL5PiUurne0ag
	 zC0ahpmBsGDNLwcDZYtiv5E2YPThBPi4cq3EDDPiFMhgr2ATcqP8CeDa2Udw3+RFtcVgk
	 ybxQUZDZbVsDOLSuecXZUw03AWsKYXSce4lBaSUNNR65MXzL9A0nBwzi8IsJJG/OH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SxOGGSpI;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28824606A31F
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 00:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28824606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=SxOGGSpI
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso2052259b3a.1
        for <linux-pm@vger.kernel.org>; Thu, 24 Dec 2026 16:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1798157560; x=1798762360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDyV67MFIxQ+TM/GxgPL4BXg+XYDTFGotgofKXRw9Tw=;
        b=SxOGGSpIPmyISI9McyWfszeIfghZyFcoaL0R0osRVgP3gHxe88qVgoApyU5oEOlibc
         Xq5jsGn/QGo68LB82yM3k7E+Wd27QK+aKIipJjBEwlz6XmNIH71rGHmGov3Cg19zM13R
         HmppLbMaWLFns/gQV6AmKSoM72bi1d5LW7nYsgBe7KHFviGNJXv42QmG+f9D3mXTYEzJ
         6X5XLCbanUJAsdkko8FcSfTV/QvkS86LP8vB/r4FBKtH09p2BC8ULnkdrzpN50rW1DdN
         lydO4qp/vrsMvx7x8QLN3jr4K95Ai7He/6b+WfIzEohrYeKv/cnjBE1DNQJLvkfNaKBE
         9N/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798157560; x=1798762360;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HDyV67MFIxQ+TM/GxgPL4BXg+XYDTFGotgofKXRw9Tw=;
        b=bTytuU7K4L7dVqRe7WwuO4dIDRBpp9pdZlMsE3ZBxQwsecXp7ACVzisT27I1B3XG3k
         XejGcgE9GeZmSQixdTmu4KzszxYSYb1AxhXrvhX3nF4HwJYnz7NeXt9BL3rKClxO+cCC
         vb0CgwZM6VDZYmL7XhHXJ7hbB/c7vHox6mzB82o2OEj8Vw1q6JYjXGGzF7EHNN4kRnYM
         GOnURh8CcZEzEBjTKP+ITV2PnnLN3Mt6GMsHJjrZanf8qZyICD5JNqG/pUwFh6E7iJVH
         BKWO3iBg11DS7xBgb1WyDW5pWnvH6cTJvz2IkMJm78LtrHGjwhbegF18oblIklR6hcu4
         k7uQ==
X-Forwarded-Encrypted: i=1; AL+hErGuh9jG/+MjHOuuhf474XPaLTHdnV1DA35B5DhcJEOsA76Hca+O5/t6isapsmUUUGpIhhZYOzK09w==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+wwdbKaVsrFZXQJY+1VrjNl4dXa/9prcnPL+GkRmbaA2XkRNC
	VSUAPuIe9aiv+ybx4xiRAC4UvsTXSPcknFbJ32oiU4c3WFP+xSoaX1wBO0EGAJHDv/E=
X-Gm-Gg: AZFdTZerewGb8/MYM19aZJbWXnTSxaHGhkYjuXtHqeo412mYoAc25Z4F3gMSDKsg5wr
	bYQvE9oaXnrBBygqChYrmCX6ar44helthNZUHqKtv5POYVgA9b03w+eZD/V85YOq/op/L1g/LlU
	urVnI2D4SAM4VkqSTVjhpG4g4LH/nsRR7pk7h6mfOSqI/LoVxr0RmjEkZrM4yhdfD35AJOItnL3
	VJ2fK/Dr5dIKBeSFktjgD8uvEmH+iVh/M/WFtjF0Z7ZYAtCgp1rtp8/m5duq0OvNvzkwyxnRzi8
	2WYYMvSp9UU3dZbWlAZcZ6wCRhu+lwThLUTA4aqJ4kMCHvyMR69ucQY0X2MsqJYU16AUHBAJlmZ
	R+fYJSFunXJ9zCe0EWOdlMO0PdMtVN2tChWYwLoVWZ2e0mKoKtCSIoQ82T+1rg7uZmNEcHH+o5K
	5VVGmSgxlQlzTn1//Vlb7uR23XQhI4yJIOK6Merfh+uYt6DXck9spYw4D0PjIvKaSRoiU46oOlG
	ruBb0tFI5UNd0q7h7f1Bk4WKQL+VHNk9LRec8qMsN0NUPTb7fjdpGU0BJ0jlSDmlYQuSopsTx+Z
	RbZdklO5IO/7ghMY4hlIG8X4TS/QCRQsvdLMypIZhACnGw+c5aO5PHOGz3Sv1q9DXSpVhpcW8Z0
	7913BNLVCzCVVo8C0eOFmtJMYnuXnpnFM7O2oiO27E/1b4iVi9lLIe86u04buYyKR
X-Received: by 2002:a05:6a00:b603:b0:8f2:283b:4e80 with SMTP id d2e1a72fcca58-8f26fc1f6a9mr6453328b3a.22.1798157560160;
        Thu, 24 Dec 2026 16:12:40 -0800 (PST)
Received: from power9.lan (2403-4800-34cf-9200-7dc7-75cc-6ab7-4d81.sta.dodo.net.au. [2403:4800:34cf:9200:7dc7:75cc:6ab7:4d81])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623c3d8sm13360431b3a.14.2026.12.24.16.12.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 16:12:39 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <lenb@kernel.org>,
	linux-pm@vger.kernel.org
Cc: Samuel Zhang <guoqing.zhang@amd.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Lijo Lazar <lijo.lazar@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	amd-gfx@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [RFC PATCH] PM: hibernate: Resume devices when the image cannot be saved
Date: Fri, 25 Dec 2026 11:12:29 +1100
Message-ID: <20261225001229.42119-1-8@tle.id.au>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the hibernation image has been created, devices are thawed so the
image can be written. Since commit 530694f54dd5 ("drm/amdgpu: do not
resume device in thaw for normal hibernation") amdgpu leaves its device
suspended in ->thaw() in that case, as it is not needed for writing the
image, using pm_hibernate_is_recovering() from commit c2aaddbd2ded ("PM:
hibernate: add new api pm_hibernate_is_recovering()") to tell it from
an error.

If swsusp_write() then fails, hibernate() frees the image, thaws tasks
and returns without calling into drivers again. The device stays
suspended while user space carries on using it.

On a POWER9 PowerNV machine with a Radeon RX 6600 XT and a GNOME session
running, an image that did not fit in swap gave:

  PM: Image saving failed: -28
  [...]
  amdgpu: Move buffer fallback to memcpy unavailable
  [...]
  EEH: Frozen PHB#0-PE#0 detected
  [...]
  amdgpu 0000:03:00.0: ring sdma1 timeout, signaled seq=3896, emitted seq=3898
  amdgpu 0000:03:00.0: Starting sdma1 ring reset

and the device did not come back.

When the image cannot be saved, run the ->poweroff() callbacks followed
by the ->restore() callbacks before tasks are thawed, like
hibernation_platform_enter() does when it fails. amdgpu skips
->poweroff() for a device it left suspended and resumes it in
->restore(). Wakeup event checking is switched off and recorded wakeups
are cleared first, so that an event from the failed transition does not
abort the pass.

This is not free, and it is a sequence drivers have not seen before on
this path:

 - Every device goes through ->poweroff() and ->restore(). On the test
   machine USB devices are reset, the NVMe controller is shut down and
   reset, and the network link, which went down at freeze, comes back
   about four seconds later than it did before.
 - In shutdown mode ->poweroff() was not called at all after a failed
   write.
 - The pass runs after platform_end() and without the ->begin(),
   ->recover() and ->end() platform calls that
   hibernation_platform_enter() makes around the same callbacks.
 - A wakeup event that arrives during the pass (the power button, for
   one) still aborts it. Devices whose ->poweroff() callback has not
   run by then are not restored. The same holds if another device's
   callback fails first.

Resuming the device from the driver's PM_POST_HIBERNATION notifier was
tried first. It is too late: tasks are already running, and with a
compositor the device failed again about two seconds after the resume.

Not changed here, although they can leave a device in the same state:

 - user space hibernation: snapshot_release() and the SNAPSHOT_UNFREEZE,
   SNAPSHOT_FREE and SNAPSHOT_POWER_OFF ioctls;
 - hibernate_quiet_exec() (used by nvdimm);
 - test_resume mode when the image cannot be checked or read back;
 - power_down() when hibernation_platform_enter() is aborted before the
   device's ->poweroff() callback has run.

Tested on a Raptor Blackbird (POWER9, PowerNV) with v7.4 plus
work-in-progress PowerNV hibernation patches and two amdgpu patches that
reset the GPU at freeze, and in QEMU powernv9. In both, the swap of the
resume device is switched off before hibernating, so swsusp_write()
fails with "Cannot find swap device" before any I/O; the -ENOSPC failure
above was not repeated. No test had a wakeup event pending or arriving.

On the Blackbird, with a GNOME session on the Radeon, the devices are
resumed and tasks are thawed 3.7 s after the failure. The session was
still usable afterwards, and in the following 30 s the kernel logged
only the network link coming up. Its windows had moved to another
monitor. In QEMU the ->poweroff() and ->restore() callbacks of an NVMe
device run and the device works afterwards. Not tested: any machine
with ACPI.

Signed-off-by: Trung Lê <8@tle.id.au>
---

Notes:
    This is an RFC: I am asking where the fix belongs as much as proposing
    one.
    
    include/linux/pm.h (v7.4) says of ->thaw():
    
      "Undo the changes made by the preceding @freeze(), so the device can
       be operated in the same way as immediately before the call to
       @freeze()."
    
    530694f54dd5 skips the resume in amdgpu's ->thaw() once an image has
    been created, which saves a lot of time on machines with much VRAM.
    That leaves a gap when the image is then not saved, because nothing
    calls the driver again. I can see these ways to close it:
    
    1. In the core, as in this patch. It covers any driver that uses
       pm_hibernate_is_recovering() the same way (amdgpu is the only caller
       in v7.4). The costs and the cases it does not cover are listed in
       the changelog. I am unsure whether the pass should be wrapped in the
       platform ->begin()/->end() calls as in hibernation_platform_enter();
       I have no ACPI machine to try it on.
    
    2. In amdgpu, by resuming the device when the hibernation is abandoned.
       I tried this from the PM_POST_HIBERNATION notifier. It worked from a
       text console but not with a compositor running, because tasks are
       thawed before the notifier is called. I have not found an earlier
       place a driver can hook.
    
    3. A new notifier event or callback issued before thaw_processes() when
       the image is not going to be used, so that only drivers that skipped
       the resume do any work. That would avoid the cost of 1 and could
       cover the other exits too.
    
    If 2 or 3 is preferred I am happy to drop this patch and to test
    whatever replaces it. The amdgpu maintainers and the author and
    reviewers of 530694f54dd5 are in Cc for that reason.
    
    There is no Fixes: tag on purpose. The gap dates from 530694f54dd5, but
    this changes what every machine does after a failed image write and I
    do not think it is stable material as it stands.
    
    About the testing:
    
    - The test machine has no ACPI, and amdgpu needed two further fixes
      there before it survived a freeze at all. I will send those to
      amd-gfx separately; they do not touch this code. A test on an x86
      machine with a discrete Radeon (hibernate with too little swap, or
      with swap switched off) would be very welcome.
    - The QEMU runs (TCG) print "hard LOCKUP" reports from the powerpc
      watchdog, one of them 14 ms after this code starts. The same reports
      appear without the patch, during boot and during image creation, and
      none appear on the real machine, so I have treated them as an
      emulation artefact and not looked further.

 kernel/power/hibernate.c | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/kernel/power/hibernate.c b/kernel/power/hibernate.c
index e365e440cd52..c8dcd25791a1 100644
--- a/kernel/power/hibernate.c
+++ b/kernel/power/hibernate.c
@@ -762,6 +762,37 @@ static int load_image_and_restore(void)
 #define COMPRESSION_ALGO_LZO "lzo"
 #define COMPRESSION_ALGO_LZ4 "lz4"
 
+/**
+ * hibernation_recover_devices - Resume devices after a failed image save.
+ *
+ * Once the image has been created, a driver may leave its device quiescent in
+ * ->thaw() if the device is not needed for saving the image, on the assumption
+ * that the system is about to power off.  If the image cannot be saved after
+ * all, run the ->poweroff() callbacks followed by the ->restore() callbacks,
+ * like hibernation_platform_enter() does when it fails, so that such a device
+ * is resumed before tasks are thawed.
+ *
+ * A device is only restored if its ->poweroff() callback has run, so this does
+ * not help if that pass is aborted by another device.
+ */
+static void hibernation_recover_devices(void)
+{
+	int error;
+
+	pr_info("Image not saved, resuming devices\n");
+
+	/* Do not let a wakeup event recorded earlier abort the pass. */
+	events_check_enabled = false;
+	pm_wakeup_clear(0);
+
+	console_suspend_all();
+	error = dpm_suspend_start(PMSG_HIBERNATE);
+	if (error)
+		pr_err("Some devices may not have been resumed: %d\n", error);
+	dpm_resume_end(PMSG_RESTORE);
+	console_resume_all();
+}
+
 /**
  * hibernate - Carry out system hibernation, including saving the image.
  */
@@ -851,6 +882,8 @@ int hibernate(void)
 				snapshot_test = true;
 			else
 				power_down();
+		} else {
+			hibernation_recover_devices();
 		}
 		in_suspend = 0;
 		pm_restore_gfp_mask();

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.1

