Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897156;
	b=sx3w4d/31eE8ek7Gz5D/Mg6Dd6P/v1Fnx9FooQ6uFT6sye2wplnhSgvRV2Nwjys31AsN
	 tIstJBy4ffOiV8fN8PYd0s73YVw9GVtJtmxj4IKT7+HOkHksOvsZxN8SDbNqllkpgQP/R
	 jqOK2wBsTp57+3YpeX9T/Scc61rJXmAf1QIzn4dApviVyeN/RPgh+UVvYyRw8OheV0Gr3
	 GWLjnFyL7hVXpx8Jrs9uh6N9595NbmF0pD8dfXlGptaIEZAMpHTuyHlw030O1KESZKmSa
	 Yb13IG8Z0aKx0Ewt1v1fmZBzK592FrxmlsXO2QfujrJkAyo/psR238VnYsBEUTZOipA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yWrr9zhPeTz5ycmaulS4Tnz1J3dwIuLmcBKE69IEvMU=;
	b=jFMqZnWebSDzF+PeAPFVOeUdoT/Igz0y+v5TeF7DRdgrfVRLamDK5eEFGThPfMB3sNqO
	 d0UzJcvee5xzQVpYWOvl9KsMGO3/a4to4aH8j1DU6fb3qQO5JFdy3jQJ7pxcWrB3vL+Ac
	 of9ypiMYzrXkBy5HKVjYzp/X3x3GWxMJQ0UvX28/vzwZwNFDw9kKX51jAmP8Z2DdzWYkY
	 bShvGbqrl5WVa/olhprKzqip2e/7QbWZ75Gmzh2pecg2du1Kkfe+PUBH8HdAHeq1N557s
	 DlaCkU1Wct9/Go8L+zaXf+nBW2jzcaWFxA6wsK1rZQLn1Ah7gFBk+yKNYag0Hbs6fHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+bV3lQD;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DEC606A31F
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 13:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+bV3lQD
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab8092b33so14100144eec.1
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 05:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798897155; x=1799501955; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWrr9zhPeTz5ycmaulS4Tnz1J3dwIuLmcBKE69IEvMU=;
        b=R+bV3lQDg86xj2TcvYQCb+8TM8WKEUxgquRy9BKVddOuEc7hd7hMKwiRLvYbOHUtTG
         BWhlQYDK3GPtkpVUY5cLi0njkX6llPsZeGzQhzY66U+WT0uprgJroYxSacu4Gw/9b6h8
         b8B/k5VZ0Z/YLJVKRfddJldr/CFBDKT05ktnF93bkeVFDzjbxeJR2ZG6/kpTVGUHu50S
         kcHtlnQujEfdjLP95svFyrczuDFgjTqob068Zb/NT0kEQYAbRRVx39+ikKwta3R4XqaJ
         rWHK3g5SIamGn463tfXYcqwQM9zXLU5cYo/NILAE86vddu1IaCCW38k9iwXd5v+qqAg1
         a1cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897155; x=1799501955;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWrr9zhPeTz5ycmaulS4Tnz1J3dwIuLmcBKE69IEvMU=;
        b=YCfUd8yo2VI/jO7CtZVAzT2Hf7WL6waNhMPpKd7i8J4FuHbkKaAukkN3mv9kB8FLEj
         6YZDJMIOzJ3PBcB4myaInpY3Jsl8VcK1bWu4gG3OWrLhvnSZn5Uopb5wnzS6p3XXrP45
         kmAl54lM38UEcWJZRCY1sa5F03TlDEii3pEwzSwSwQxST970+gl3mH3xJKsAJ26YAR8v
         NJHvyweABmNSPhK1RsmJGZRECcqRFzdo6pAlwP31YtStOCyVOU6HI9097Pa/OgQXoTNX
         kwBENwqxrALrCIRf++FWXcVF5ICrBChV+mh3HbNKo+GojD7oudhYovJKxl6xrD/dUo1o
         qWcA==
X-Forwarded-Encrypted: i=1; AL+hErEm9nemTwj5ddq5XNm9CF1bkHZkFyLEuS4B9ytzDnzAw3QR7+wKryWN7oPGk/3VUDzMiQKndazfwA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEK+62yGd23HddFiBtU/w7y112NbG1yWK3I5/VmSZJx6rSIV/WI
	k/pAEgNcq6FtwYgnV53hpk2MdwJjxRchT7M0rNLRBbec/usO8Usqgtm0
X-Gm-Gg: AZFdTZfnY0tAKYz2LtriP33qihWxyVSUSXkwA/kRFDKBboTXICmEnBALJcjlpLho/pD
	I/k3MaAWYfbU2LasoHz7uKiDYoBdflCQBCh0jScK0HOi1kdcmXZ2TUXHw7kpC8HgtKr+bD3AKRE
	IXYjV51eW4FgXUYc9MNh9dwIKluH0p4Tip5TP76ecpqGKoyuudCcjE1b8tDwYA67TdnLo7iRmEv
	E1rj6Ose0QuSXFE36wL+1qB/KipGfi4gUBVsRbUQy9bn+/ARt7m3/Ml/hBa0Kx1Tedw7Y0U5Fr1
	FqHlg7CsXbaDHOwOqNEqHFSoIWB2pM4cv41pwJp9y45Hi8X9mIgTF9xm0qdPReWQ5wyAgiahk7w
	gLfhYZXAR2wSfSJufkvCdSNtLuaaxupGYj2Le8iWFmkW3sSBv9WHWfmta30djSiJBaqub6jdy8o
	bAfOBnyjvsmZplAUUruB3jqFS62/spLsh1hqx8NUylZeONGtNKaJVqFJSE1ouQef6QnOW7WHbAb
	Q/mzKAl329nJaQx0rMdFABjw58n91rgKkx7PnEMGqWMgzerPf8oI59RNEHpmvI5btBnhDExcCps
	JtZfZoIF9Y4g9j3onEqZgOnf3/lW5LbOG03lMW/4Wq0Lajfd4MLDIbRBy/opxE/Bc052pP3LrMZ
	sFfvmt3a9hkbkqnPv
X-Received: by 2002:a05:693c:8942:20b0:38d:176f:7bae with SMTP id 5a478bee46e88-38d176f7bcemr29664858eec.7.1798897155526;
        Sat, 02 Jan 2027 05:39:15 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm96149586eec.29.2027.01.02.05.39.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:39:15 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Marek Vasut <marex@nabladev.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFT 0/2] power: supply: bq25890: uevent loop and negative limits
Date: Sat,  2 Jan 2027 19:09:07 +0530
Message-ID: <20270102133900.8bd1fe793b8e3b48@lapis-mainline>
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

Two fixes for the bq25890 driver. They do not depend on each other.

I only have a Silergy SY6975, which has the register map of the BQ25890,
so a test on a BQ25890, BQ25892, BQ25895 or BQ25896 would help. Patch 2
needs a battery that the chip calls warm or cool, and the input off:

  echo 0 > /sys/class/power_supply/bq25890-charger-0/online

Without the patch, the count of bq25890_irq in /proc/interrupts then goes
up by about 25 a second, and "udevadm monitor -k" shows about four events
of the charger a second.

Patch 1 was tested with simulated registers (i2c-stub). Patch 2 was tested
on a PamirAI Lapis One (RK3576) with next-20261229 in high impedance mode,
with the input plugged in. I have not tested it with the input unplugged,
where the driver does the same.

The SY6975 itself needs the series that I sent today:
https://lore.kernel.org/all/20270102131748.ced79cbb9093a02e@lapis-mainline/

Utsav Balar (2):
  power: supply: bq25890: Reject negative charge limits
  power: supply: bq25890: Do not send a uevent for each NTC reading

 drivers/power/supply/bq25890_charger.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

