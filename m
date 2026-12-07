Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635513;
	b=xrOu2RLzQ9DCWnqiCMEs0gvNzPnKU4GgOVbWaobXi8oHlkGeD44Lzb6Oum7z5xWCnuGx
	 KBOKeLrEBlOUgcMi3+OQfoqVIcDlp3ZFUR+vLPoIEAkk3Zh13LIssqIgDTl6n2FloPka5
	 bnwejN8e32ZA+PtJZMu5LRS+EXzAcI88HIJL6ZjoTEDh+J6A9Eh9OcnV7dIQBj+jQv3jN
	 yrUj2/llSAYQVqF9nTZzNOCm6TG6jvED7ZR7Ftye8AscfWy2xboIkz/N8zgwh4215n1tL
	 53dc0CcLc/rewEfHe0uirxucrc38o9BMJscMQCnK6sX+yzo4rRfxQ8o5lGDbPFnLBCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+oULJ5igC7SSHESaLqJLybreXAKFU5BnhpJngmlEFIA=;
	b=ocANf8xlzzK5sfFE1rzRWGy3fsIcR4LawHoKaMoTtFY8d9jP0WTyGe52mXLifYYyYymf
	 w51156u+jgkaSFiO1boJX0j2wJUXOhS4QB5XTnSusb8yC97QRqI8sYwJehd6Bhq6AREiB
	 Umn7EiEimqhUYvesmBZ5/VlvouBCO+vp9LEA2Ypd0YkuQxTAXHt+V8p1jA2HRcKVLmXv+
	 ASht8KNLk2DpLYO6Mz61/UHvG3zas0ta37d03yZTyDhmA3cu5rFg62PzFkKnE8TPg9/pM
	 /ScsK7oW/uSKg0npdO5lBzeckFDRlvWdTvvAaE4cd+zJZvsr2t8X2wkvjeBantlyLXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="hRgk/lKB";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C5360A2608
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 09:25:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57C5360A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=hRgk/lKB
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so1662155f8f.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 01:25:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796635511; x=1797240311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+oULJ5igC7SSHESaLqJLybreXAKFU5BnhpJngmlEFIA=;
        b=hRgk/lKB+FkGwxEcBYsiaOq/faktm3hHMTstLnQXdmpn0subSQHamSo/BIZ+M8sicn
         Flldz7T65oMB1MH5/JG9LVbxS6qMwjMeFWrWMRzYyfxv+IrQStwx1bOmipDh5Q8fTMuV
         07naohIEm3ikh8cetzvt6PuU0erPV9P6sj4QX1V/fVvaPBYhmC21E0ZHdle5zy6vODKv
         Cp3yKqmD4Yk3AuY4TpilZii8bStSPhQgxT1+JuAynlXA+UHJaCaIB+8+qowvHU3ndEds
         VffY012SSFuOEjZPNvPTcJkaXzZFSO7Mpkr/WZmJBMliwZIrK74WJ4FY7oDJ+PWIjxZ0
         dyug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635511; x=1797240311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+oULJ5igC7SSHESaLqJLybreXAKFU5BnhpJngmlEFIA=;
        b=Pxki2AgJDmci6/UhsjYtemCNeF/JFEwE35P3Rak+2cR28W4kn0jeXiTGaCEDk+h2Xv
         6hiH9E+lx0vCD0ADbyagM2s9E22yscbEKaQAF1p5HxZdGziewYxe4k9b3EeLn2RKuKzb
         zrszyPConQjf00Y8okO4yjuECCqBDTqj+eppYXPH3Fsidv/tUqMYM+A8KK7v97GWWpiB
         hWpBkyVKy6BTNAtjG2u6AV0E/hMnP8uoZs8tUcXja1ZOKHB7E6Q/Pq9bBZrUN4prkVFq
         bOiTcRcSY9LwkUeiYDT6yTxXCJVeGqNhD/bPlFdqsdK0iOTK6NdqF9P6WRTU4Tpj8UfU
         htPw==
X-Gm-Message-State: APuU4Z+0i3hxDWnV7nScnzHXmIcRgtWJWBRI+UYTKpp1xAryh2krybF3
	p2SVeFCThlbNF5tOXxc79lhrdSEHSAhe7QHcceTzqnU3hwtPy7hM3PyEvZJhMckqqQQ=
X-Gm-Gg: AZFdTZdcAQ9dbwnavYxm/AHSLcRw2uY8eMD2Mu9rj34PQW/vW+kLWhoIQWoGMFj6L1M
	8Vr90jMNCiOza6MjFZycN/8JRwRWaQo9GLri8bN9XM7LeZD0hnw+ZhvEN5tKl8gGhj82r5hTYQy
	FmzabK61iSsHq3Lnl+F8voiTREu5saWusKvYMTI+QTLhnqPPIX98sUooD8Zc8b+Hy3iDMJmveeY
	EfbeFyZj7k3U6cOkjBSE6JWQ5BFh10QF2UlaAnVdcOuociESV8ECgF5EBcy6UcfYnBbRBCrE6tA
	TN3F7ya/p00jXC0h0xdlEOLfGmWNqp1E4Wzwz/LJcNDYWZMOBWBDBQ3Rc/7fdVQg4rRLyglhdGF
	59pIuR+S4KgJkAFR7CWRqMsNXQWtbpLQZIf9HrwbFTERuQS0SpozlraSbYTIFhpJXzth58pQytX
	WaVyfzN3QMrhtHiRGKP3Qmv/U7TQMa/Gdy8T+IoxNDF63VgINe+c2d6yCsB4wlkmB17RL7wawO0
	98EU8eLh7XH2ePC6zIHje7SMa8HHoK0pV/vVvk9vjQh+QaV9V55a5Tzr/aXOiefVodo5qtFTFxH
	CObVek/dTDRT70M6wyuVS8DA02zt5Y1gPAh6dWg+zXl6Cyd37M/uaOG2NToa8rk2RoNvDBz2Uvg
	pMo26jWP8
X-Received: by 2002:a05:600c:828e:b0:4a2:392:9de2 with SMTP id 5b1f17b1804b1-4bbeb8ede8dmr186743555e9.28.1796635510855;
        Mon, 07 Dec 2026 01:25:10 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm647058565e9.11.2026.12.07.01.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:25:10 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 07 Dec 2026 13:24:47 +0400
Subject: [PATCH v2 3/3] power: supply: samsung-sdi-battery: Set the
 charging temperature range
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
Message-Id: <20261207-battery-charge-temp-range-v2-3-63894c48af54@flipper.net>
References: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
In-Reply-To: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3147; i=alchark@flipper.net;
 h=from:subject:message-id; bh=6PiCUJmEsx98WpIK2zGzRy9+lU0B7l80VgnrvZh3he4=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWSLVRftu8k9+ccucQndhv87709sMi1NOxp3i0N0cr4W5
 4sWJm3HjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKb60Q2G/9HqB9XNbvc9CO/yu7NGVFUllnFT/4yZt+w7Lxv4hBU66wNVTLPtmRr
 ifdL3+fJtGaezQ1Q4F1YKnV24bofp/GlazQyMAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Give each battery a charging range equal to its operating range, as the
firmware parsing does when charge-range-celsius is absent, since these
static descriptions skip that parsing: keep their behaviour unchanged.

Leave any correction of these limits to a separate change, but note
that they follow the charge-block thresholds of the matching vendor
kernels, which count in tenths of a degree: the -50C and -30C lower
limits look like a unit slip in the original import, as -50 there
means -5C.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/power/supply/samsung-sdi-battery.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/power/supply/samsung-sdi-battery.c b/drivers/power/supply/samsung-sdi-battery.c
index 33565002ee27..da283735df3b 100644
--- a/drivers/power/supply/samsung-sdi-battery.c
+++ b/drivers/power/supply/samsung-sdi-battery.c
@@ -659,6 +659,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 60,
+			.temp_charge_min = -50,
+			.temp_charge_max = 60,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -703,6 +705,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 47,
+			.temp_charge_min = -30,
+			.temp_charge_max = 47,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -747,6 +751,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 43,
 			.temp_max = 49,
+			.temp_charge_min = -50,
+			.temp_charge_max = 49,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -790,6 +796,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 60,
+			.temp_charge_min = -50,
+			.temp_charge_max = 60,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -835,6 +843,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 60,
+			.temp_charge_min = -5,
+			.temp_charge_max = 60,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */
@@ -879,6 +889,8 @@ static struct samsung_sdi_battery samsung_sdi_batteries[] = {
 			.temp_alert_min = 0,
 			.temp_alert_max = 40,
 			.temp_max = 60,
+			.temp_charge_min = -5,
+			.temp_charge_max = 60,
 			.resist_table = samsung_temp2res,
 			.resist_table_size = ARRAY_SIZE(samsung_temp2res),
 			/* If you have tables for more temperatures, add them */

-- 
2.56.1

