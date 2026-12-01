Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155277;
	b=LEmbh5ctweWMI+TnDfqduYMmK8Uk/E0PYQRIjWl2bj/mQsMiywHSURADUQHvXDz+Wmv0
	 FB90nvyCywWWqj+anWGJiLOa6mCq7DzkRo80gN/bOC4rSQ+KwUxXt3br6e+EHhUIsIOQf
	 ZMeu2cJD/dDsK5PX2uwMskdjBN4oLTCTn/dMUBozCryg1n+rGkkGr7o1UwKT5u0n65yCj
	 tl/nZkDKMnk++HHmZLyY7tnvwfSXrqoSplGwnN/QBUQa1QUe8ClTxwEMANnz9xUcbV/5U
	 IqIc8xOi8q39oE7Cf+yw6brYSGyfo8H8NhJmIJjP66YQKJDXAodbtHveMxWmk/MbznQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LCNLsOuj5h4zOEftaLdOJ1jqlpQRamqoV304DMtD/wE=;
	b=QzJggmdElxstB+Dq27cgkBcLuq4zXrWGMi/IJx/Ofd3/Acs1zGXXQUsWUHZeLSAdDJWs
	 XDMP6FLeqS7u2cKhOAQ5rXYulLAIgUuzZeKrv9lrkkKqf+dABzZr+TCJGgJR9aylyn3eI
	 q49QzgKcKhN2trgBn+uEi+kGE3VUb68L6IUuFzqM3ewMJ3IhMlpLI2gCdv6b1mRt3FhY2
	 hxRA4LXKYcJx6XvK9tACTw6XdScrLRqCtKXSFcht94mX47mmOIbLKHLjQ/4EP/F2cmP0q
	 dAJmhQBDZrmcTJEuL7XXcWrOaiexHQKUtFlqZ/DGkLGdTG8+zYnFRG51pxKh9050pDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WX545tei;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02555606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 20:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02555606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WX545tei
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so3627986c88.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 12:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796155276; x=1796760076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LCNLsOuj5h4zOEftaLdOJ1jqlpQRamqoV304DMtD/wE=;
        b=WX545tei4AbAdA2NJoX6tnYZSWJw4Krs+bQjnIuc3lEQPFwbdEXqu9HoUjIHNKxoRD
         v/EWHROmykHgKaM7v+1Y9v1xDlWuKG3AeUL22PzkJyDdugO2JKhYwaV6fEeSUmrmjqX/
         iTR2HnkCHpHtw5v/LgCesXUK4FEDwBwYHl2ag=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155276; x=1796760076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LCNLsOuj5h4zOEftaLdOJ1jqlpQRamqoV304DMtD/wE=;
        b=ZMjp5XB9LIplM5bz0dA8AaJX006bog1Eed4KB4qsDAH3Pc/RC+O+IyNa4q5Cy4f/dy
         znlcfz9dszJHJ8JG25G4Npfr7BE32nEgKRqjrTalATm7k8EUB2iohex35KYWVRKaUKgi
         25l9SkoyVhRRDmajpDkDCWPW7UpcmdcVBon1+V7HhACEGgPm/xjCjnvLsqG/YTXX59wy
         zVedLy/ePBhX9fk5rRTBsAnXPvUsFgiiKNAAbY7tX7bzojhjWkBJh6+O7N8Ph3gAXAqw
         Rz62pFKDfVpD4a9nhjadFgqzDG4coV8jjAgzE24Jd/VpR6CU9NNWkUf/2HJb/HHG39Fz
         c/Rg==
X-Forwarded-Encrypted: i=1; AL+hErFF1VwtVf5BHJdx93+qPIPybi4k4i/4ke4phAnANGHRHNoWLeAfKpcwzmti4G25yONXGPoI3B2yvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lw/bHC8XD7opXnX1/biO3Wr7aUAAL6Up6PuzLp9WU6y/kPU/A
	JdS+jSfRPuKH7X0JNddeg6NVGgQPOZNJfZky0eLD60o3/ksyqpGGM8Gv1UXFuqhsuQ==
X-Gm-Gg: AZFdTZdyjrimeWMZcY2x4gx3lyUiGEXLAVU8Y9V5dwp/7OIeTH5dpN09hyYDcYrh0gs
	sUpykzI/bdcJFejbeFmq+X/CQhs4tFwMG8siZli8y4rlrzHhCEMKWpRG6gADN/J6FY4ubInJK8v
	iEkPoWFgWlLo7Tin9JMtCn5mfusHv60KRGGpPFpbKpXBsV3E1uK1SQFp5wxZG0oqqrPbDeDpW2y
	ajDZRjQ8KCHsxZ0n9tKygCtWE2HAE5ka81hRIHMDdRSTc2APn1LMSGBrfl6IVc1+POGh1S4R+uO
	vMvr8Pp68B4milwbW4Axx7qz7ojp9qjO0K34Xu+ZuD4u/9+1CYH5xLXa/HpeQxVjTGDgcEiBnjj
	X6Rqta+VyUU+JMsjQT5YMVvULasqHGGzat9GwXdpa6DFYvmp7x/jrKoiFx9z5tGN1lJntKrfjxD
	qQuMnWThpMRsOs1BrCixc6zqLuQv90NduiQUpp6ep3ruHbNdgWzASIlPCfu6Q0Ifu1oHpMJd2RV
	Rqib98lO1eitbabr/ONpyOavbVFbBPfrA8rReVDgg08GrqFmunx7h0a6sDkRl77BUmdO2M4/Qk0
	qYYDF6rHFe9kpriXmYq8Z0pjKoo8uhtEmCq/M98LPEAcD67sMg3I7sWgcAFLVclGEJ4=
X-Received: by 2002:a05:7300:5994:b0:386:a915:8b97 with SMTP id 5a478bee46e88-386a9158dcamr36674553eec.27.1796155275826;
        Tue, 01 Dec 2026 12:01:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4a1f:3e7:2ac1:9562])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-386ffc4ab65sm25714540eec.22.2026.12.01.12.01.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:01:14 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
	netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-pm@vger.kernel.org,
	Javen Xu <javen_xu@realsil.com.cn>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH net-next 2/2] r8169: convert to runtime PM autosuspend and drop runtime_idle
Date: Tue,  1 Dec 2026 11:59:20 -0800
Message-ID: <20261201115920.net-next.2.I545ce58606cd838e64ebecc272cf6fe982729d69@changeid>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261201115920.net-next.1.Idb20d02896f15f4a79b68a9fee4f3bed1ea49543@changeid>
References: <20261201115920.net-next.1.Idb20d02896f15f4a79b68a9fee4f3bed1ea49543@changeid>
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

With rtl_mac_link_up() and rtl_mac_link_down() holding a runtime PM
reference while the link is up, rtl8169_runtime_idle() no longer needs
to inspect netif_running() or netif_carrier_ok() to decide whether to
suspend.

The remaining job of rtl8169_runtime_idle() is to prevent runtime
suspend when DASH is enabled (which is determined once during probe) and
to enforce a 10-second suspend delay (i.e., reimplementing autosuspend).

Thus, we can replace rtl8169_runtime_idle() with:

1) holding a persistent refcount for tp->dash_enabled and

2) configuring 10-second autosuspend

Note about some subtlety: pm_runtime_put_sync() appears "synchronous",
yet in practice, rtl8169_runtime_idle() would always kick a timer
instead of suspending immediately. This is important, because we want to
avoid rtl8169_runtime_suspend() -> rtnl_lock() in the wrong context. So
we avoid "sync" helpers, and use (async) pm_runtime_put_autosuspend()
instead, in case autosuspend delay is ever configured to 0.

Note that after work present in the linux-pm tree ("PM: runtime: Update
last_busy before calling rpm_suspend() in rpm_idle()" and friends),
there is very little difference between pm_runtime_put() and
pm_runtime_put_autosuspend() for drivers without .runtime_idle(). I
stick with *_autosuspend() for now, as there is still more cleanup to do
before any *_autosuspend() variants can be dropped.

This is a step toward removing .runtime_idle() support from the PM core,
as discussed in a few places, including:
https://lore.kernel.org/all/avXs826ikSctpUnA@google.com/

This conversion was only compile-tested and not tested on hardware.

Signed-off-by: Brian Norris <briannorris@chromium.org>
---
Patch 1 is a 'net' candidate (the regression is in v7.4-rc). Patch 2 may
not be, but it is highly related. I'm not sure how that should be
handled, so I've kept the whole thing as 'net-next'.

 drivers/net/ethernet/realtek/r8169_main.c | 41 +++++++++--------------
 1 file changed, 16 insertions(+), 25 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index 79da7b72dfd2..cacb24bd743c 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -1075,7 +1075,7 @@ int rtl8168_led_mod_ctrl(struct rtl8169_private *tp, u16 mask, u16 val)
 	RTL_W16(tp, LED_CTRL, (RTL_R16(tp, LED_CTRL) & ~mask) | val);
 	mutex_unlock(&tp->led_lock);
 
-	pm_runtime_put_sync(dev);
+	pm_runtime_put_autosuspend(dev);
 
 	return 0;
 }
@@ -1091,7 +1091,7 @@ int rtl8168_get_led_mode(struct rtl8169_private *tp)
 
 	ret = RTL_R16(tp, LED_CTRL);
 
-	pm_runtime_put_sync(dev);
+	pm_runtime_put_autosuspend(dev);
 
 	return ret;
 }
@@ -1119,7 +1119,7 @@ int rtl8125_set_led_mode(struct rtl8169_private *tp, int index, u16 mode)
 	RTL_W16(tp, reg, val | mode);
 	mutex_unlock(&tp->led_lock);
 
-	pm_runtime_put_sync(dev);
+	pm_runtime_put_autosuspend(dev);
 
 	return 0;
 }
@@ -1136,7 +1136,7 @@ int rtl8125_get_led_mode(struct rtl8169_private *tp, int index)
 
 	ret = RTL_R16(tp, reg);
 
-	pm_runtime_put_sync(dev);
+	pm_runtime_put_autosuspend(dev);
 
 	return ret;
 }
@@ -5780,7 +5780,7 @@ static int rtl8169_close(struct net_device *dev)
 	tp->TxDescArray = NULL;
 	rtl8169_free_rx_desc(tp);
 
-	pm_runtime_put_sync(&pdev->dev);
+	pm_runtime_put_autosuspend(&pdev->dev);
 
 	return 0;
 }
@@ -5840,7 +5840,7 @@ static int rtl_open(struct net_device *dev)
 	rtl8169_init_counter_offsets(tp);
 	netif_start_queue(dev);
 out:
-	pm_runtime_put_sync(&pdev->dev);
+	pm_runtime_put_autosuspend(&pdev->dev);
 
 	return retval;
 
@@ -5983,23 +5983,9 @@ static int rtl8169_runtime_suspend(struct device *device)
 	return 0;
 }
 
-static int rtl8169_runtime_idle(struct device *device)
-{
-	struct rtl8169_private *tp = dev_get_drvdata(device);
-
-	if (tp->dash_enabled)
-		return -EBUSY;
-
-	if (!netif_running(tp->dev) || !netif_carrier_ok(tp->dev))
-		pm_schedule_suspend(device, 10000);
-
-	return -EBUSY;
-}
-
 static const struct dev_pm_ops rtl8169_pm_ops = {
 	SYSTEM_SLEEP_PM_OPS(rtl8169_suspend, rtl8169_resume)
-	RUNTIME_PM_OPS(rtl8169_runtime_suspend, rtl8169_runtime_resume,
-		       rtl8169_runtime_idle)
+	RUNTIME_PM_OPS(rtl8169_runtime_suspend, rtl8169_runtime_resume, NULL)
 };
 
 static void rtl_shutdown(struct pci_dev *pdev)
@@ -6034,8 +6020,10 @@ static void rtl_remove_one(struct pci_dev *pdev)
 {
 	struct rtl8169_private *tp = pci_get_drvdata(pdev);
 
-	if (pci_dev_run_wake(pdev))
+	if (pci_dev_run_wake(pdev) && !tp->dash_enabled) {
 		pm_runtime_get_noresume(&pdev->dev);
+		pm_runtime_dont_use_autosuspend(&pdev->dev);
+	}
 
 	disable_work_sync(&tp->wk.work);
 
@@ -6411,7 +6399,7 @@ static void rtl_mac_link_down(struct phylink_config *config, unsigned int mode,
 						  phylink_config);
 
 	tp->speed = SPEED_UNKNOWN;
-	pm_runtime_put(tp_to_dev(tp));
+	pm_runtime_put_autosuspend(tp_to_dev(tp));
 }
 
 static void rtl_mac_link_up(struct phylink_config *config,
@@ -7054,8 +7042,11 @@ static int rtl_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 	if (rtl_is_8116af(tp))
 		rtl_lowpower_hidden_functions(tp->pci_dev);
 
-	if (pci_dev_run_wake(pdev))
-		pm_runtime_put_sync(&pdev->dev);
+	if (pci_dev_run_wake(pdev) && !tp->dash_enabled) {
+		pm_runtime_set_autosuspend_delay(&pdev->dev, 10000);
+		pm_runtime_use_autosuspend(&pdev->dev);
+		pm_runtime_put_autosuspend(&pdev->dev);
+	}
 
 	return 0;
 
-- 
2.56.1.911.g883d8bcb20-goog

