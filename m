Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005843;
	b=Pul6VJINo6UzR/8Hya/Uv4sN40PJQqTb3HZe8gt0LQ9z/a8pA5FKJTB8MiQQg41JN0mV
	 3ZEUY/uBUUC77qCZIFxFa/AxZsCNU6mHfCW6lA+u/c2JydX9d93KXLEJrnctfbqZeGm4s
	 JQRmxcapI7NLm913Fr3EuzZJaqZokav0Gzta8O3MLCSw3/2tiuCnGNtFlQt7foU467yMi
	 f5xkSk8aZ0HMJsyM+PIx9LFpDkT96lphz8OVbZQqj73IQ2RNvc+GWxNybBQeJNi8zReic
	 B4r3b75M8D8rQyyog6ndrczZhiE8RT3j4AyNpYb7DMLvCrWztm48b8TIegcBlPttVvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
	b=RY+PhsDjnbX/6jfeTl+pvcjwbKICrDt9Xgbd/rTcsNMnpvC4bDUFa8wY9zPeECdzIBgO
	 hafhmf5n8VlA0Oq4bFgJ3ZCwXn1h8Z3erokS7OlguEvjZT25kcm5PKaqWfnIfqF5XpCrx
	 TTQuKG/rWBx3D4cwoIR+1p6YOEynTQ5eIKewekBvRNhmv495T0z3iaja3ZGww7TXFJyox
	 Hpl5TV+Sq3HwOcFGPxePKfjNO/2/50Sbj0Xl2rG3lCl7hYBbd6Vf7el49cBKKYK2OIOHD
	 h5+PDo0StOgPqLyOW2/8yIyaQUlur1rfEY3zF4kMGNiyiXLAOq/MsJHVbw53nC9ILXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDhUC52y;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68329606A68B
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68329606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDhUC52y
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so6735325e9.3
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005842; x=1797610642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
        b=rDhUC52y6ADuTVCcYz22vVA22wb6xPpwLw6X3zQhQ0N4CqqUVvg0zo7aD8zq9/m+oY
         0JfYD3DBLTF76mrgtazqj4csdDgj58xK6jYphDJFaqhLH+giks4WhSydEA20kmh2AecG
         DWME+3d0ySyo5zl67D3ScsXEflaP/znZplkMjwdTodyvYpueNvLULnHbEqbOLmT72xm3
         YQ1ACIm3x7hG9fFgWoyRkuBoRBxxFUb/3KCWYFhJWl97ubYqiDe1G84eP/GiXwZLAIGf
         kOWg4UnMzet4ISSVrLZw93P2+ohY+YIi7oRDIbfANAgoxXgIzIs6Dm+wFw3kbtlTIRIZ
         fVpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005842; x=1797610642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/v3Ro0aOFCqoYrXIisPZghH3NAw5hDSZaxGysCPYck=;
        b=kyoT6wQmiRLQM2njkqTB3MCXgJWCj+ENv98aX6pumRmVZdhUBwqODrcigiD1GUgr7G
         JhIiwgkoOTkNPCQvj+ASwD8zva1N6jcNMf1R396qJ5sX058Vaz3n+BfWWLVUn1cw898m
         rQKiC055EHL+yI0TevJDJs5DpvmakqjEe6jU+USFkKsMkbvrMtKJ0qKfX+3pfAZHq5Mh
         BaCOA1VkdczFnSePQkDdvI0kZdGZ0xbnp9ahFYS0KEhZi9oj2A7ZnfmKCmnA7PxS+JkN
         ZNp09dnrBDNcZW0HwEi/N1vlRQDOQ0RLdkKhXaJXF5GiJhN/6KbJ4paLwCMFqDevSbjM
         jdRQ==
X-Forwarded-Encrypted: i=1; AL+hErFZlCT2QAlExcmEpFtQg6e9zbQOpSYtFARy6TM5uZYZy4IdlnL/On0I/bOAhGGyMHtKYhra3tmiJg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/K6+/wvM8lZgLftqPm3wdHgDddr7Oj5k63pcKam8skAPaJqIBv
	il30WW4EpesEgDYLnAiVsBHC4eXc2mDWx3xHc2s1l8zMN9T+VulnfHGG
X-Gm-Gg: AZFdTZc3emhtoXsZn3I1Yhuggnrm+hUd7TyQjVNz97DyxmwtmKWS00YO6BLFm4R+U8p
	yKWGp2b+Lfe7lyKjINdtblnMRIPssbMraWDWU8jQsUgSPzfh70fquCJOxnllsepgysh1BifbB7W
	gvPZyOftZIWTLGtHCAPEKBd1VzruT3P0oSKxDqdQHNBS4/Vso08ahW8Ghylr+stukZCqepC9dlu
	UnFw4vhLi08sZb3xUdbWyRPtbvWCcavbtOQBuPspkkswvHy0aZqePeba7lLbz3YCuXpcvkqocpB
	IPwOfz2ceinu385+OinnJ2sqkRHt2yr7cVy3rnmRg/sVC0ZN31JXLtINMUDmtBppA7S+F99uc5B
	xlV/kPW+6GBnIBgmbWBqzDIdX1HJJ4jR+V4l4MKdmHGTpIhxFe1dG4Lkmpxrq4oKJFLZRawXWBe
	qAHzHPlP9ixh1qalIEaJgY0aIePNNui/SAPemiJ6HxQN0fyEW4GWyLvoLYoTh4+ugniRDPbV/GJ
	N07NkExfxwlNKRQpw4M6AQqMJSFteS08xwG1wGu+dhIZt/9k+xSHHhuvXqYUa5LVfWplBAb/sWH
	nsWL+iF+G5pcd/kfqM1im+vYMWe269kb5aOuE7l3sfULh2pWaJnuQuuceTXLumKGB3AExWNWaw=
	=
X-Received: by 2002:a05:600c:4e51:b0:4bb:e63a:eb62 with SMTP id 5b1f17b1804b1-4bc27be15b2mr56793295e9.30.1797005841711;
        Fri, 11 Dec 2026 08:17:21 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a79e417sm48067555e9.11.2026.12.11.08.17.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:21 -0800 (PST)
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
Subject: [PATCH v3 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Fri, 11 Dec 2026 18:16:03 +0200
Message-ID: <20261211161608.1773-3-tvlad744@gmail.com>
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

ucsi_unregister() disables notifications while connector work or a
partner task may be waiting for its command to complete. The command then
times out, and canceling the work or unregistering the connector waits
for it.

Connector changes are ignored once ucsi->ntfy is cleared, so disable
notifications after tearing down the connectors.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index ea8a8972317d..e1f11f7482f1 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -2442,20 +2442,18 @@ void ucsi_unregister(struct ucsi *ucsi)
 
 	ucsi_debugfs_unregister(ucsi);
 
-	/* Disable notifications */
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
 		ucsi->ntfy = 0;
-	ucsi->ops->async_control(ucsi, cmd);
-
-	if (!ucsi->connector)
-		return;
 
-	for (i = 0; i < ucsi->cap.num_connectors; i++) {
+	for (i = 0; ucsi->connector && i < ucsi->cap.num_connectors; i++) {
 		cancel_work_sync(&ucsi->connector[i].work);
 		ucsi_unregister_port(&ucsi->connector[i]);
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
+	/* Disable notifications, no command waits for one any more */
+	ucsi->ops->async_control(ucsi, cmd);
+
 	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock) {
 		connector = ucsi->connector;
 		ucsi->connector = NULL;
-- 
2.43.0

