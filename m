Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326902;
	b=QaCzfaRxKKEsQE2yC8W9dJfd/SIqMMBrjfifZN3TPdDr9e7UGIa3mOP9WRdlupopTm6l
	 jC5gUirT5UgQnc7er/GPBC3HZLfWCQq7N7+897YYuyNtVTOZCvHtZKvKmi4e5nfhIkrCU
	 50F/Vu2pVcB5fsTKguFYQ7PujEoI+HWmSoKMCsElQKRw2zmsvD4jSs+iw4dxiZWOCRUca
	 cj0omNNyqTGMoEeuCfrzW1aj6i9BDT5oHY+2cl5EfeF4J3+cmeTq/JM5rLwbA5nlv8Mgu
	 +I5tjKBuVE6JXQ55MkhmTkxYSNmhfoDN1+SqJlDsUvE4J/o7LEvupHZjfEsaYXXfuEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rEaMv6kzGhOdr3jZNWaAZ4KiKRUUM4xXQ6ywfB6no1g=;
	b=WJhQ3p/c/qgREXjw3EHUJTtBfqLSJm0t17algeHMQKoZDdOmw6orHXl5J254Mc4S4eje
	 rBrs0fj+iyOv+Ifj2G0nxXjalzIfRMpDz75zYzzfgoIGHtOHfdnqhogSrQgXa+3vrUCU7
	 9a+5vq6xNkl8yIh2ByM0RP7omd504jkjJD2NNTm0MYq2SKsoWzZ7dtvCfkHhg/uO/+zw+
	 sO2/NPFEaD7zdMY1ufTVq/4JRv/bAW1TjLnPSgHN4y2I0pi+Dop8enMUH5GZA4T6DGfL2
	 +PBg8fCp3MaIJM4e9i9ZB/FsaaZxNCccAAnKDQG7ZCsOm2gtT7Gf5dj/lK5yVtFHYqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FG70CHlr;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E338260A3826
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 19:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E338260A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=FG70CHlr
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so145048eec.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 11:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326901; x=1796931701; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rEaMv6kzGhOdr3jZNWaAZ4KiKRUUM4xXQ6ywfB6no1g=;
        b=FG70CHlr2V/ckMbAdVy6dF4yHbrx/1t6u6JnNo2eVIQlIUpJVmAbA2a+Ti8AyjCt98
         kdEDijFrB3mUvfxRxJidfN+YVwn0O+ebPP/TJhlchVMhxxftBfdwQhIAmgOv4xSD2HOY
         AjYGrck161oTZ3/Clg440lQna5eAwkSOxFWcg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326901; x=1796931701;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEaMv6kzGhOdr3jZNWaAZ4KiKRUUM4xXQ6ywfB6no1g=;
        b=1oB9Mtfwcflz4407YHSa4deg7YERsoIGsZ8j7H2+C7G7gwBAGck7ZjUwW+5Y7/aZqs
         TffamXFLlreziYlETQ7MbUoBciXXEZ7AxQZKoydEW0lklWQ54lqoQ4xGGhUDXtiwjyhP
         7mdjchStMbw/e9SIVlXE5AS1Pq8ggQu9PKAb3m0N5atsSP/1CRcUSNSaBMuQvHxA7ixg
         /mbQmvc2JVaVSJNUvFwgl+dhTgmxRhypX3W5Od2HmQbON7TNOBCJgnxfeG3FPjeAnx0+
         VgIckDNlgNmmH42yQZq7QeL+qCXyiozUm7HxKcACfjspbIFjLG1vVgd89GbHDZsLrEPA
         g/NA==
X-Gm-Message-State: APuU4Z+W7Ny5KeJqcs/OVMVyVkH5ZcPUnbZDLbsg0s+xm+3nGAm6slLB
	/s5tCorzLUXiFGRHYLAlyPh88sPvoG9xs09nlCQ3dOPLSmlXTj0neYUGmSxB3NewAA==
X-Gm-Gg: AZFdTZcyOmGwmWTkArCUE6aQ08cKff1Xppd3/qv2y4A+j+hO+fgcr0BsHbhAhKnq7Ke
	r7kGzu5rsjxw9bkv9UEm091ipn8PKDsgLCxOQ9+PQfXeZq+TKNY13GiayBTCpL16KF9EmKlFF87
	WcT2/CKy50wgo37v3op9sIEqDoHbQ7waQrGUNcsjDtVBWeVps0Dr6FXni4Mt1CJAq+Ub6XbwuAh
	z6aZiO14lBqKRVEIW0HtRfgu0a8apRJY7dKybTNwU0JjcUAr8c3UOWFFNO5c4sd5FVhVZ3ZXUtx
	EMTjxzm8NrLV81dS9uOQETHNdIW0ywdK/XAwtnl8ZjHa0CXt6cPO2a6tbG6nWC8g3bNfq4tpwA+
	/ExPoBH0a2ck4mETdpsz8qsHVWSdgUhhZ4JvvdwnIztCY++8kNLrtrRsk5WyEOYNbQvlvc7rWRp
	E9LYTxIUIzjy/lwKozZoz6e1VbJPhGlNDsz8Fo05Pr9LItPjtzhOgSaRSPBq5Qd5RDDfstEC9G2
	xXq/TWAEOE4UH8vcWh/s569AHaqmdJeFP3ImMC29/d2Aw2z4cE0Gp/+W6yZxGUm1GPU+PQeUMEh
	5mRXDMDNLJe4lqTflsGisnkaWHzlW4kcCgFOOJkSGHPE2j73DEBmpbZXuwtJ46SnKPA=
X-Received: by 2002:a05:7301:1e92:b0:387:4b48:637c with SMTP id 5a478bee46e88-3874b486628mr1605301eec.8.1796326900999;
        Thu, 03 Dec 2026 11:41:40 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38744926333sm8139265eec.27.2026.12.03.11.41.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:40 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 4/5] PM: runtime: Update autosuspend helper recommendations in docs
Date: Thu,  3 Dec 2026 11:41:05 -0800
Message-ID: <20261203114105.4.Ide792abd8f6ea7c2a29ea4d3ed23ad58d50218ad@changeid>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203194116.2654103-1-briannorris@chromium.org>
References: <20261203194116.2654103-1-briannorris@chromium.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Now that pm_runtime_put(), pm_runtime_put_sync(), and the
PM_RUNTIME_ACQUIRE*() guard macros update power.last_busy and respect
the autosuspend delay automatically, their autosuspend-suffixed variants
are largely obsolete.

Update the Autosuspend section of Documentation/power/runtime_pm.rst to
list the deprecated suffixed put/guard variants alongside their
preferred non-suffixed counterparts, while keeping the remaining
exceptions where pm_runtime_suspend() and pm_schedule_suspend() still
ignore the autosuspend delay. Also switch the Section 9 pseudocode
example and the PCI probe guidance in Documentation/power/pci.rst from
pm_runtime_put_autosuspend() to pm_runtime_put().

Signed-off-by: Brian Norris <briannorris@chromium.org>
---

 Documentation/power/pci.rst        |  4 +--
 Documentation/power/runtime_pm.rst | 44 ++++++++++++++++++++----------
 2 files changed, 32 insertions(+), 16 deletions(-)

diff --git a/Documentation/power/pci.rst b/Documentation/power/pci.rst
index 38e614d92a4a..a22b835bd1a8 100644
--- a/Documentation/power/pci.rst
+++ b/Documentation/power/pci.rst
@@ -1069,8 +1069,8 @@ to decrement the device's runtime PM usage counter in its probe callback
 function.  If it doesn't do that, the counter will always be different from
 zero for the device and it will never be runtime-suspended.  The simplest
 way to do that is by calling pm_runtime_put_noidle(), but if the driver
-wants to schedule an autosuspend right away, for example, it may call
-pm_runtime_put_autosuspend() instead for this purpose.  Generally, it
+wants to schedule an (auto)suspend right away, for example, it may call
+pm_runtime_put() instead for this purpose.  Generally, it
 just needs to call a function that decrements the devices usage counter
 from its probe routine to make runtime PM work for the device.
 
diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime_pm.rst
index d29d45b437b4..88fdb0f80a52 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -628,19 +628,35 @@ registration the length should be controlled by user space, using the
 /sys/devices/.../power/autosuspend_delay_ms attribute.
 
 In order to use autosuspend, subsystems or drivers must call
-pm_runtime_use_autosuspend() (preferably before registering the device), and
-thereafter they should use the various \*_autosuspend() helper functions
-instead of the non-autosuspend counterparts::
-
-	Instead of: pm_runtime_suspend    use: pm_runtime_autosuspend;
-	Instead of: pm_schedule_suspend   use: pm_request_autosuspend;
-	Instead of: pm_runtime_put        use: pm_runtime_put_autosuspend;
-	Instead of: pm_runtime_put_sync   use: pm_runtime_put_sync_autosuspend.
-
-Drivers may also continue to use the non-autosuspend helper functions; they
-will behave normally, which means sometimes taking the autosuspend delay into
-account (see pm_runtime_idle()). The autosuspend variants of the functions also
-call pm_runtime_mark_last_busy().
+pm_runtime_use_autosuspend() (preferably before registering the device).
+
+Historically, the runtime PM documentation has also recommended using
+autosuspend-suffixed versions of many helper functions.  These are largely
+obsolete, as they behave nearly identically to their non-suffixed counterparts.
+Avoid using them in new code:
+
+=======================================  ============================================
+Preferred                                Deprecated
+=======================================  ============================================
+pm_runtime_put()                         pm_runtime_put_autosuspend()
+pm_runtime_put_sync()                    pm_runtime_put_sync_autosuspend()
+PM_RUNTIME_ACQUIRE()                     PM_RUNTIME_ACQUIRE_AUTOSUSPEND()
+PM_RUNTIME_ACQUIRE_IF_ENABLED()          PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND()
+``pm_runtime_active`` guard              ``pm_runtime_active_auto`` guard
+``pm_runtime_active_try`` guard          ``pm_runtime_active_auto_try`` guard
+``pm_runtime_active_try_enabled`` guard  ``pm_runtime_active_auto_try_enabled`` guard
+=======================================  ============================================
+
+There are a few exceptions still, where, for example, pm_runtime_suspend()
+ignores the autosuspend delay, so prefer pm_runtime_autosuspend() when using
+autosuspend:
+
+=======================================  ============================================
+Non-autosuspend                          Autosuspend
+=======================================  ============================================
+pm_runtime_suspend()                     pm_runtime_autosuspend()
+pm_schedule_suspend()                    pm_request_autosuspend()
+=======================================  ============================================
 
 Under some circumstances a driver or subsystem may want to prevent a device
 from autosuspending immediately, even though the usage counter is zero and the
@@ -675,7 +691,7 @@ Here is a schematic pseudo-code example:
 	{
 		lock(&foo->private_lock);
 		if (--foo->num_pending_requests == 0)
-			pm_runtime_put_autosuspend(&foo->dev);
+			pm_runtime_put(&foo->dev);
 		else
 			foo_process_next_request(foo);
 		unlock(&foo->private_lock);
-- 
2.56.1.915.g69d5ec7298-goog

