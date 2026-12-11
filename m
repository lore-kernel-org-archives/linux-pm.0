Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005876;
	b=LCpkn889Au54DK81APHXJdgbYH9YemkZeRUOvhg7fqrPFpmhPcWBjSERA1nmPX9Fa4BT
	 0hkMOC8SlQHJ5sy5grFxnM6vrFNs2I5pHll4mot7oop889IvYZee8gc0oNs/OPX2epKrW
	 7oMnD4vWC9xhcta3dFjV9yBN5BJpbEuhAPHKPl+hh0syUK8DF+y66j0kGyQBJ+CNDgEym
	 1jM1cO16VdCrcxiV3gcQiOpODLW+sCNpi8ahjIgjp3aGfR3iJW1xf2UxnwkThZTMJJZ33
	 TDXhf6UJbXmDrG6s9hY+kNlqFvN/ex95JW7RHLwERfzQCCsIo4ymCz0tDZFYi8zpsOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
	b=p5mZw+6Lsh3+oNRW5Uxy/eVrD6qbnBxwdYLapybzvJ5VmWx+Buf5X4jMDC+bVJmpV7X4
	 q5QMnxQ4+h5SCQ84mvKxJwM291PWFOSDZgHrkwYj8Zje6PF6hCxt4bNiQOnFM5Tphn04b
	 TsWURaeEXGd2+ajkCARDRhl8jm7xpXmYatiaKTbUkX+xvuAxwKrxdlAoKjiWPFqfPtE+J
	 JGA+emwWBvd01VamwDx9zskJTNGeb6XCFtO5sbAVC/F0wd2yl0jgHeviD1m0OD7uRcnWZ
	 J0tIi3gZwuA5Ze0LXexeeKX9QW2Ob9fFgWjUlaVjZiffnqlp/CYWQbl/7WVD5hxppxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLfHUJV0;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA46606A334
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA46606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLfHUJV0
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-49d05d51553so8112305e9.2
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005874; x=1797610674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
        b=iLfHUJV0hJ3MAEy2y7hCChjek29BoXgmwuloshEn8TcydvvETZeXflid12nFXLyZU3
         uAc44/QLZ8WwbuK7+/+2IgFoe5z43mEkr48RXJNgr1JQcmv5m7q/Q6vQfsxOEBE74DNO
         7CHEvfe6P+I4riLosCi14uiIMYzo+bMVYPEWqXRT0k9tkyXlXjd+toVL+7qbhHHYHJbW
         H43DWEwAsVaU2uvjcW2ogDOl7u2kCXeK0Kei7h/hpkRw8EL2WkfZS9mxj2by4fPjVfnl
         OTp37DZ0iUDkdGUFUmu3eAjNVH39moDXEIX6Cgin5vQsGppZgnOIdFnDP0usKwuhK0Hy
         1fEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005874; x=1797610674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
        b=XsSURhaMwf+lFRQNrFvOBzqu/42HVR4MOf0AzKpdXp5WXhD+itEVyXJfl1SLCJiO/I
         TRKk75C4OXB2JotZuWHqAcB5lVXMgEgmCFZ5DfwcsBmxCLTs54xiwIchFHHEDQPIzhHF
         8mr0tlODqXwqhveS8NZV/ciFZ3kYetUJEZzvPL3POk4zRMDkQD9zlLBj4b72/xV8+Mwg
         JsX2DWRTshpnCtD0R4qiDZVdEp18kwr47nwvqn26nqACmZBdEOrZh+jUv2hnOLfw0tLz
         2O/mjDm53TqrL07JHcTA09xJixTwtVtom60R9OFJmxISLabkAvgwczITOeSE/TmpIDnh
         WVJw==
X-Forwarded-Encrypted: i=1; AL+hErEtlpS0F1rfB683MdfOY3yBEzYBjaBCzAhgTjCuKDIIse7QYgydCl7cINgScDnOEqCZKkO7mEB2sQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/UhJImOkJY0Wnwnao/+onjtt+zequNvuBLcHYWVUNGrfr3be2O
	lNT2/pRbgoGtP9MrjowZNJtuMIGzhkBPBg+meQ5zQspqRei6Yb0Kl0Cl
X-Gm-Gg: AZFdTZcMPgoyDF7lFZPWo+lUicED1O1HapcEbTvqZ6v70kdFSPFw++hkkc+WdTSbRfJ
	l14UCwachiV7UwaqFoGq17jhqrwiYRu++9VVNZ77vCpjYu+fg+9lcUf7GhXqPCP96wfFcqRAktQ
	Fj7W1Ioz00jMH4bovRPtiM1Kfzm9ZYpIHyZPvDlzrWIt9kwFtgs5LlRJavjaZtxNo8uVus0mXNn
	DZiUnWfv90yReU+1g+C5pOTk6wy7UU608rmFFCdIEHT0Updh8JyX36bZNfTWRiHtkNkF2+u7/eQ
	1+26qtr0ena5GDIG5wCU8bOS8cWj3FD4PMBXPl5huchXbBlfgPg76wNglD6ekLzLlrp6JvGlmjf
	EtnqC4NPwXUybFZk7c4d3mqxVkwVqGNgSbXqp2ANIdl8vk2il2fNai9AUJ3gvRBsM0/YnR2U971
	eiCW/UvMCKVJAiqWzgRcasKEnMn2WbHO0sgkv/MxtqrgVNi442PAOj7y2GwNhHR8as4BPWpCo41
	FKv4RKOG2B+fBqpqNYqhIypkLDBBwsN/nWQAKlDPrTPoizAPT+CgCHM9AJZ17uAo19/dJozCIRd
	HMmKLxOMNeSetHzwTbk9Q1dt46easGbfWBvCV00/awJosP1MgZ7ubRiZNzR94wIJTG6MT2BLxA=
	=
X-Received: by 2002:a05:600c:8b78:b0:4bc:21ce:1668 with SMTP id 5b1f17b1804b1-4bc27bf11bfmr63045125e9.35.1797005874048;
        Fri, 11 Dec 2026 08:17:54 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774ab3sm60761565e9.4.2026.12.11.08.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:53 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/7] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Fri, 11 Dec 2026 18:16:04 +0200
Message-ID: <20261211161608.1773-4-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

When the remote service goes down and comes back up before
register_work runs, the work sees the service running and UCSI already
registered, and does nothing, leaving the restarted firmware
uninitialized.

Record that the service went down so register_work unregisters and
registers UCSI anew. Re-read the service state and clear pd_restarted
after ucsi_unregister(), and only mark UCSI registered if
ucsi_register() succeeds.

Fixes: 11bb2ffb6793 ("usb: typec: ucsi: Move unregister out of atomic section")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..74b7babe5d73 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -313,19 +314,33 @@ static void pmic_glink_ucsi_notify(struct work_struct *work)
 static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
+	bool pd_running, pd_restarted;
 	unsigned long flags;
-	bool pd_running;
+	int ret;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
-	if (!ucsi->ucsi_registered && pd_running) {
-		ucsi_register(ucsi->ucsi);
-		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
 		ucsi_unregister(ucsi->ucsi);
 		ucsi->ucsi_registered = false;
+
+		/* The service may have changed state in the meantime */
+		spin_lock_irqsave(&ucsi->state_lock, flags);
+		pd_running = ucsi->pd_running;
+		ucsi->pd_restarted = false;
+		spin_unlock_irqrestore(&ucsi->state_lock, flags);
+	}
+
+	if (!ucsi->ucsi_registered && pd_running) {
+		ret = ucsi_register(ucsi->ucsi);
+		if (ret)
+			dev_err(ucsi->dev, "failed to register UCSI: %d\n", ret);
+		else
+			ucsi->ucsi_registered = true;
 	}
 }
 
@@ -354,6 +369,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
-- 
2.43.0

