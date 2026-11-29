Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959927;
	b=zltcp5El3dP0JWAS2/2rDvG7dXrRCYhgeKUHdK4XbAGV8NPrR9Je9dBJPotirylMdi7C
	 DpzFFz+/QgbltQ8OvRF9hUmG9VVBmM1R8uJRWSrpskpgyfNw/4dZyvi5DwwHQHzVsAiqO
	 tSTHdeRX3m63VPu/oxhI6YyaK69uA3SgSqDaPWyTPzXk1Oboq8R2WX+kAclePojoIURAb
	 wIGyxKxxbBd+XaRhPs0Lv782R7VhqC+C/eMm0CXVMA78QllQydGvQh0yQ5jLO0kgL2K+H
	 f2uh1jxFi+GNpXOgL2Cv2tLP6mvDKQMX6SOwK16IncP0v1ZmERkQ+Odu/psii+MHhyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
	b=OxdUaV782Mu0R8vAmCoJU2iYKHS34R/g1cqm/FLnOZLVxMupy1EB9vgUT8m2x8UWzyUo
	 5AWHD99nFa1W9k2+RUt2rXISKMZ9qu25LbheQUAOPEZD5naxUzcmtCrWJnmaSQyHTathq
	 Vd3Dkq1hNC/CRI8Nv+1Au9NQFHg1PSypI7JXzAvDW8WuWnaoM6S6ivmyV+gk8X1gKHgcl
	 LKCj1Z4Gq11GqbZfSt9RRqE2SDYde19VKHPSp/qPUJfMgdE2FvgXgdmYBGnEY+v6HJob3
	 erWTf7N7LOy40Ho7pCB2MUNK/gKTLdwuVtVcO3/lc8kBBm9Oz1WIOvwJIrS0ocJmcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UneobUT/";
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A95606A327
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 13:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A95606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UneobUT/
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5646526f8f.3
        for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 05:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959926; x=1796564726; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
        b=UneobUT/I1DQ4ZeCqfQEfO60PeoODsxJ7SWM4YgwirXww4TotEcBMrokYtScQ4R0ZN
         vED325a9uRFXXJmuugiYsADTwYVOZ0e6iXzc48Kvqj9m5lhiEahF16zRMT0nb5+jmtWW
         ysVgOQhFgoN1g288tcia1LXe7cLATYNisItU7eX4/TwvNYNzex8kI3Iy8ppH4asAR0Ly
         mj4GBKhVsJO1pGdu6x2js2m6FT/q/jISH4O1oP3AbFH6ViQm7Uv7MqMLFD3Bg7a9Ob3B
         LNVflFSPloPxwBKwQsPht6O+wT+5hdM6t8931grvNWNQRxWmm6dcSEG4icaE+Maae/Pj
         rSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959926; x=1796564726;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ESNoaQUzmk1BkaQJ6FaZLHlIU46K3VzSfU9ga6HXVXM=;
        b=awVTGH7hMNwuXrD4qCjpCg86fQxortBUoFN5hYPJthnmBqoinrjDQMLPudBBb2HLmo
         //FeKZZqxjBR9v7lAEXAK4UOvtBwc/pENQWKkIjFDAR2hSfypkJ5qtJeyhBbyAeOV3Oh
         lJQBEKFjeveaFeyUsiiAzWMTGjmzcAlfuMqwYNPHFZnxMRFAT4TuCe7RNs07epg1xZPr
         rTKIiI6XXIlRJCqiseYyyqrLHRLE0/3IFwnTVQ3KMO8ITMb+jZS6byhCG25Bk0VDGpzN
         XkVdBZFSrVgjJx8dG6EZNTnW/wq/lgNtsZBB8dJm0n6rH5Gsv0c2xttUdjTCjLzYxsLU
         h1lQ==
X-Forwarded-Encrypted: i=1; AL+hErHf+mBDkorA0R0HBILEaESKuV0Le+5/TTw5ZzCz5f3hJcgsZNMREyE1ShV7i2bpBuJiGvn2huv+AA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/zOt7NmcLw2IxAVUVCfLWpOraTs23XOuq8vlLYINt8mn79F25
	YTr3WRGjzLvb3eg2X5KNK7uiwGMqmU9D5m2tbuDV12dlfie4TvSdCrza
X-Gm-Gg: AZFdTZdU4QT0iAuyTWBBZ1xCnXLSbbSkC9QxBc4ugIePhSAWxLj1sr2OuHUiKyiscrL
	Hg4G6geer7/uJ2t31iTyp7m4H8nXZFu18Z7w4yEra/2gKP1jm7t0s/O7P7/ZSIRT+nYZOVoq8W5
	RYZ/+pfsQ93QccNg7FEtCoc08nyY2L8dZUQRHDrvhPHHd4+vjQVxVNLQEPkVadNoFS5oirOc3db
	DAej61g3v5jl+6BXCcjQbpoDCnAYF2MHsf11bOtbQw0W3S4d7VzX//bN5ndsUSgairgNp0TRXQC
	IKHB+/K1JmUTzDrqBg+J4Kklimyq7BJrHpSdZCI4ZoWqhFaDqnWFl036gQdMdKXAbtel96aKnMx
	qEaZFw1z6vBQy7jBBAKMCxkz3zbuBxOh1yJikaE9ez6bG6/WfXQqbwbVnn6unDJ27HXk2PovVxL
	BhxG9BI7WZoVXEi5vFrTShc5Z4kfT4Z9yFQjEDpQePn99Ij4dVIjr+SVUNT7iealcqr2ZPVHVlM
	fK2xfvJ9BavRb+Z+3o5hFEz5N8zXUb8FiQhEhfSgET129rRn3PsAR+wJ7YJlS2tf39y0UhW8YvJ
	cIhxjiOUmKtHi1wuouVajK+ohKZ89w0+c9cVg5Yu5QWxOU6dvArLGw8p
X-Received: by 2002:a5d:4d4a:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4abb5fa133amr42707817f8f.57.1795959925740;
        Sun, 29 Nov 2026 05:45:25 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dcf9sm57880432f8f.32.2026.11.29.05.45.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:45:25 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Sun, 29 Nov 2026 15:44:37 +0200
Message-ID: <20261129134442.579-2-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

When the remote service goes down and comes back up before the register
work runs, the work finds the service running and UCSI registered, and
does nothing. The restarted firmware is then never initialized, and no
longer reports connector changes.

Remember that the service went down, and register UCSI anew.

Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..053571027182 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -314,18 +315,22 @@ static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
 	unsigned long flags;
-	bool pd_running;
+	bool pd_running, pd_restarted;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
+		ucsi_unregister(ucsi->ucsi);
+		ucsi->ucsi_registered = false;
+	}
+
 	if (!ucsi->ucsi_registered && pd_running) {
 		ucsi_register(ucsi->ucsi);
 		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
-		ucsi_unregister(ucsi->ucsi);
-		ucsi->ucsi_registered = false;
 	}
 }
 
@@ -354,6 +359,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
