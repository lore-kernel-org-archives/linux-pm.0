Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363310;
	b=q8MeiZ/unRGsVRNDl5RgMfjFFHhPEoc9o3IC5z041G15QlrYh6z6xDt7z6mLOh9fVfXO
	 LYr3vC+KcPB6U+VpWxYiC62spaa/A2yJ9skTKOtTeXFzKIYE8ScitfDi+pNhqCfy+we12
	 9DkBOBIn93jMng3wK372pKCRInTSwPFISc515zwA4iWM1oLROjlLUX/g/iZcDeK8Z+m8t
	 yqWWkUFoZT3hxXQ6V5ZpitpRVUdq9hJnTCYT/yPmBgH+2plSbHNIobLWd/UpPn41kur0b
	 yf0PGuXWHxw6aJuHc53l3xVryAoU33d6tpp0KpAW26Ay7ylwcQxlpEJcJRqVZ4ICfJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lOZFlRLZZt3TqAoQSyGZlsciBu1NzLHjCy0eLRio5c4=;
	b=V9kR1CFBiubVyJ3zwcEQz5uPKx86/nOrpTcu4R3LrXP1cu1X3ViNnspEjoooC2z6Jvof
	 701WHsW1T99byD8lT6STMQS/cAW3D69V5JxECuEVxK5144RVCSHqtTm8a34/NVALjtW+Y
	 3Q5SRjxnouc43LvEKjOf1jd97q3PSNAXBj7Chzfb9kvvHkW2FyNXZX/iGES33A1mkJksw
	 vAVEA6c6TKCbI9BNbrMWJzB8oVLeoMDAGWQVO4SV1MYy4ctUlckS8Mgq9refGKpbl9wXz
	 qLFtTmeSsub5G98nLFw60JOLsN3LqHVqseAYYocfV1j1NlsiCDUl/WI5YHmoyJLbLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mGi7Lr1e;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664BE606A684
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 19:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 664BE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mGi7Lr1e
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b324c772so610892a12.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 11:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363309; x=1797968109; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lOZFlRLZZt3TqAoQSyGZlsciBu1NzLHjCy0eLRio5c4=;
        b=mGi7Lr1eM8bDrKdn7fwuyl9AFZuZDkJgqPURx+UPdrn9bzgbtKvWleyhifa2WWQL5r
         e7VhDidrOBg0wLODUtxmqfUmePWqHgwP6qQBdEhdLVBOid2JqYsX/JOC+g1hxrr+I1sl
         s7UKqz19ttNDBrR1jUX8xD1fRlQ/OYWI1MHryV/VJ1cu9Bl+VsaLOsFCwyUSUhahGtQ0
         AxHd3RtfiGtPmj4pdYutSzPQRSpuDqqH35GyCCDzHxSCGnuTHBb43kMsVqczkoi+AJTn
         uLJ2pvw+9spZJNKr1l/modvxWHr+RovHF9ZRBuzbrxuQpy/6UIWMGDV+YlmjMRBSSAsR
         HpdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363309; x=1797968109;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lOZFlRLZZt3TqAoQSyGZlsciBu1NzLHjCy0eLRio5c4=;
        b=RIUgMaQmatNvkZYoCMI9VnDSTHSOOtt9vSplnVDGDSdlN/CGn5N7v74lfwjf7oRUB4
         kgb1jx5EY0qGlM2XF/ZGM8nl9TOPqoiqPYztm7DxUxKvE4n7ZraUkP3mYPa9wmDcZVwB
         ASGZosebCDyiM74vRR40VPYNDuqLbqF2ylaLEukCy9egoB4Fr4dnlvSBCFv2IXrg5ivP
         bvq+FbJyQhO2pBb+BNMPUUKU43bWMm19uxEWpL37odgv2sEYdbXeFFc/zF6NEXsoV0Uf
         xkG+Tsume8yb1/rob0Zkvsky7I7L/mT14KFuUr+jIF/tIChmFNvxlMBxSYHfu3QRsJwf
         mSeQ==
X-Forwarded-Encrypted: i=1; AL+hErEfmMpFVjxe0sjQhDvfiO/d7YBqRG7JgUbsquioopNAxOtm7RDlN+7+mcns+EDGiZH9QBz7YIzceg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGB4OzEgl6vJhk3owAqeDJCMnZ3pw3s9EBKgBHrGDF9G1e/iwNN
	2C2Hhh0W/HIACj/OZWPZBEBbxX0Xjp4v/Vq+Q7U43y+yD7X1oif//QdjwyNUb1EeZb4=
X-Gm-Gg: AZFdTZcNrP2+PZGMqRo6hsMvw+sn7bpHmJGJXUYqrQkQmdNO6BgqDizvExPp6xHsvtT
	Opi9jW5RVZ6H1tYenShvdluiopY2uFiEJaQmASrMehuw4yF4cqZ4DzOeNvbIefXS1UAX/HHsvno
	ddA5SndBfeSAy9nop8CFCAX7g1eewwozlaJLr/gV3wix/pxgyuBriuTJ0j1/ZZrbgPJHt3LeDWn
	66WpKqLdQLl5/noKTImYJCkFL+HR8tHUK8a0XahCZ+O9IuL2CIQhJK5ZgcL55gSLWcEjIR3irfq
	THeRKYdYu7I8A5ABQsU5CW97dl2gIbMIn9KX4sm/ohozUCEIO2dhtUD8JOvT5vO5D4MY/NqQz2c
	JTM7QEBZK5NRAcBCLU8cW9giSeBY5++ihuWj25XpgHNKXFeaUpvZnKurd+QH8uc/CaZBoZT99oP
	hNFfILYtwSZvB15QP9WmtP2sIVsZsj0mZq1nlHXyicAuAb7KTfx/1hNQphRNLfA7bN2MKIDmJNG
	frlbWDLya25kXaLTuyPgAw/1+kFCCluDp3XHtADvIlnyFa1zLdkTtzBA2mNXrEAgxuhIsv/kPXx
	NT40UlCdz5S7zdNiWI88p1obZ8Z3dbB1nbY7A7YBIY8/ReU=
X-Received: by 2002:a05:6a20:430a:b0:40a:4a90:8c2f with SMTP id adf61e73a8af0-4282fe0b8d2mr326787637.19.1797363308671;
        Tue, 15 Dec 2026 11:35:08 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce3daf9a112sm149296a12.29.2026.12.15.11.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:35:08 -0800 (PST)
From: "Kevin Hilman (TI)" <khilman@baylibre.com>
Date: Tue, 15 Dec 2026 11:34:55 -0800
Subject: [PATCH 3/3] cpuidle: psci: Tell genpd when a CPU suspends in
 retention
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
Message-Id: <20261215-topic-lpm-genpd-retention-v1-3-733b7cdacbd2@baylibre.com>
References: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
In-Reply-To: <20261215-topic-lpm-genpd-retention-v1-0-733b7cdacbd2@baylibre.com>
To: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 linux-pm@vger.kernel.org
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 Christian Loehle <christian.loehle@arm.com>, 
 Sudeep Holla <sudeep.holla@kernel.org>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Lezcano <daniel.lezcano@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2920; i=khilman@baylibre.com;
 h=from:subject:message-id; bh=kRCbjPM7qEEh7t0mwDNAlKg1ljR6VyAxVc67QdhSvg4=;
 b=owEBbAKT/ZANAwAIAVk3GJrT+8ZlAcsmYgBrIZZp8UOynEE4X5oNshj5K/2QqwrAjrfg+R9+Z
 H+TfZv2BzuJAjIEAAEIAB0WIQR7h0YOFpJ/qfW/8QxZNxia0/vGZQUCayGWaQAKCRBZNxia0/vG
 ZRCzD/dmaoViZMy4YqqjjWzsQDGqkldKjFAqg/Lp3oKNhY045JolRKGQpB/yGzmQe0AI4JW9tgN
 KwmCz/iDBUSXojshDq1DnspgiYQOytIbVTh8RZUNLy5pBD2n6bUlEqpJCUapo/DOV9hrGDKbtBI
 BHNyCSYGrOgkGXs0ZI5QpLRS+zE1AYd6DSLIh/5WjzgEI8VmKIS2ibg7Obrm2ZRIlP3tJnXAKiF
 TXNf0y3b8ORuSCDSHDrlFu4blUvDn8Qid0FE3+Cbr2/Kd4eRD2pQTuSOjaaCyM6uewYC2VllwI5
 0Y8g5RmNNVpcZ9ANFSLRb8d3B+gRUzrPGJH6S8ZLyIXYyroVtS0kbDnkFijmkb4o7ZvwEOiFrQ3
 P1l1oXymbMn/TRD67fJPRk43VdCHbICiivt5u476ifb53qFdYdDwajpbNY4v2cHqIsnz4EBoA2V
 vaVMUSQ5vOP0k37pS4I2PT9Qp3/yt5WqTg1WKjfzauc0j++xB4KdyBLyRXrR5hag7dveBQcQ3QH
 OoGrTdzFHvHw0grVoNvrAhWP/552ahlRyJsSdjjbH/MuDoe/OAH+crxrRbkUlLaVP3iX5/X7lZI
 q+sntNpErSf7Ze99JUS7DLpLW2LqcDxOIfODmDh0tVHWoPGI9b4NGXgY/2pfJToxBIM6jWjuTi5
 RyE7XVq8IDIax
X-Developer-Key: i=khilman@baylibre.com; a=openpgp;
 fpr=7B87460E16927FA9F5BFF10C5937189AD3FBC665

In OSI mode, the firmware should reject a power-off domain state while
a CPU below it is in a retention state (and it does on TI SoCs). In
s2idle the CPU then returns from idle immediately and retries the same
request until wakeup.

Suspend the CPU's genpd with dev_pm_genpd_suspend_retention() when its
idle state keeps the power, and flag the domain idle states that keep
the power with GENPD_STATE_FLAG_RETENTION. States without a PSCI
parameter, such as the default state of a domain without domain idle
states, ask nothing of the firmware and are flagged too.

Signed-off-by: Kevin Hilman (TI) <khilman@baylibre.com>
---
 drivers/cpuidle/cpuidle-psci-domain.c | 14 +++++++++++++-
 drivers/cpuidle/cpuidle-psci.c        | 16 ++++++++++++----
 2 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/cpuidle/cpuidle-psci-domain.c b/drivers/cpuidle/cpuidle-psci-domain.c
index 5722365b943e..93fd6632210f 100644
--- a/drivers/cpuidle/cpuidle-psci-domain.c
+++ b/drivers/cpuidle/cpuidle-psci-domain.c
@@ -49,7 +49,7 @@ static int psci_pd_init(struct device_node *np, bool use_osi)
 	struct generic_pm_domain *pd;
 	struct psci_pd_provider *pd_provider;
 	struct dev_power_governor *pd_gov;
-	int ret = -ENOMEM;
+	int i, ret = -ENOMEM;
 
 	pd = dt_idle_pd_alloc(np, psci_dt_parse_state_node);
 	if (!pd)
@@ -81,6 +81,18 @@ static int psci_pd_init(struct device_node *np, bool use_osi)
 	if (ret)
 		goto free_pd_prov;
 
+	/*
+	 * Tell genpd which domain idle states keep the power: those whose PSCI
+	 * parameter does, and those without one, such as the default state of
+	 * a domain without domain idle states, which don't ask for anything.
+	 */
+	for (i = 0; i < pd->state_count; i++) {
+		u32 *pd_state = pd->states[i].data;
+
+		if (!pd_state || !psci_power_state_loses_context(*pd_state))
+			pd->states[i].flags |= GENPD_STATE_FLAG_RETENTION;
+	}
+
 	ret = of_genpd_add_provider_simple(np, pd);
 	if (ret)
 		goto remove_pd;
diff --git a/drivers/cpuidle/cpuidle-psci.c b/drivers/cpuidle/cpuidle-psci.c
index 0187d6a9096a..048fc9585dbc 100644
--- a/drivers/cpuidle/cpuidle-psci.c
+++ b/drivers/cpuidle/cpuidle-psci.c
@@ -76,11 +76,19 @@ static __cpuidle int __psci_enter_domain_idle_state(struct cpuidle_device *dev,
 	if (ret)
 		return -1;
 
-	/* Do runtime PM to manage a hierarchical CPU toplogy. */
-	if (s2idle)
-		dev_pm_genpd_suspend(pd_dev);
-	else
+	/*
+	 * Do runtime PM to manage a hierarchical CPU toplogy. In s2idle, tell
+	 * genpd if the CPU keeps its power, so it doesn't select a power-off
+	 * domain state above it.
+	 */
+	if (s2idle) {
+		if (psci_power_state_loses_context(state))
+			dev_pm_genpd_suspend(pd_dev);
+		else
+			dev_pm_genpd_suspend_retention(pd_dev);
+	} else {
 		pm_runtime_put_sync_suspend(pd_dev);
+	}
 
 	ds = this_cpu_ptr(&psci_domain_state);
 	if (ds->state)

-- 
2.47.3

