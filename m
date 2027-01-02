Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897332;
	b=fxw3OGMV7nx4/kOwzOJo1srSOW0cNLtdT+dWOxvrt7TqRKKmFTbdIRsDgfKMqszeTvmd
	 gfoEHmsJP0eO8QS0Q2SQRtWC86fh8eCi2mfujRPQHXSpcGdwU22tBP7xcciipHUkxkxJS
	 fTA3cXU7V3FgHi565sTtqmV99KVZTkJKl1jYb359bw9GlFrmQUSOp9PrnY1Ma4uHLZxay
	 Bhl2zSKriczkd1aF+8TlD3f9N5iTpg2evjg5FYeVqy3i+EBh744p9hd9meVq7IWLSOZTc
	 Y+Xfhh/PY0sESBF7i6VXHEMDaZaPRG5gPsK3+KlwCtWdk3JGoZTBHa2UDJNQsv9HnOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pyWyxPlJDfTH67haV8TpxjyRg9F5syTmEB3QZgZIwCc=;
	b=rDPwXzuH2MVjLc67CACNfd5qYonuzKZrkAyrJseR4TJjb3xA4HoGtunSucOX7byVgVV0
	 2u8zudhAyyFxhCfL0dkLThhZh0vTO5GYG86Kg7NJ726MpZ6yG2pqi9oFKM2IqdxHSOidI
	 pazqHlzZ4AqJoNq0SoqeRMmYewbTHXVMedufV/e+ZYs4woyGSuGkJVyE+6/IkD5/8G0Y4
	 g2D4dTVcCPxLOibMWgvA1IyByPX5jeab6KpfYIb+KpU0Ostn05+NeSOhjUBKcgBqqic91
	 ZSwHcIejeLhOq8jSrJ6e5xWqdnvyXcmLAIonnUCZqShQ8I4KUkHujjYIdJsaJi4bKJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWVCNHjW;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B565F606A31F
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 13:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B565F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dWVCNHjW
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1002394eec.0
        for <linux-pm@vger.kernel.org>; Sat, 02 Jan 2027 05:42:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798897330; x=1799502130; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pyWyxPlJDfTH67haV8TpxjyRg9F5syTmEB3QZgZIwCc=;
        b=dWVCNHjWNjkHF9KqOIvhgJ9/GqqbDlTPgPn8uEr62POi2Zg6j98I7Uy9kL2uXlNDQ1
         hsfn4MDT3lBCgDt+msgeJRhA3+MZiEBaxV6GcFS94Df+K+NUvitt02JmRtjwLAKlMo/a
         Cz9vjQGEH++lUJPsTTG/Cnx9aJDccBKO6uJ1GAif1RBX68qij6JRjAnXZ41DBQDlbj8x
         eE78N8NwI+XSAhmSuboiQ+PD4YpD+YtgIzHAOKT1jaWuk+Wf7rwcuL7maqpMsenOlct2
         /h/G/8BnGMr1k5qdwUPMU8BP7/+ZIg14+dZzpQy5NsJqY9sOInYp/fjAW5eBSrdd6i8Y
         LDUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798897330; x=1799502130;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyWyxPlJDfTH67haV8TpxjyRg9F5syTmEB3QZgZIwCc=;
        b=qj2Ylzr6DKigyu4lj/RTTSR7drzwBx5/N2AeqbUE/3GHlbpERZ8pdp4BjigpuYH/zm
         k3ZkLoJUciiIRDYpE3+nmkrR7mxuyTrF9bEa1Hq9N6tTtfziihRO/23t34UL8GCFx5IE
         3UqyTKYU3tMY4ZtcHrdkQWLqz+E8Xfz10jl+ZZ6vyqiaebf0MQsqLwKJCBoAj5H2Ae0+
         f13h27R0sWjsNgd8Pu/BGDNBF9xBAFzNXiD8rKM2pObeHiipOHke5On3HROEg/k3HtYu
         F0Yth1KdDkX0HIsDiwSp0zSqVeAFKTnM0ezr+4IhEIOEJAtnmJiVts/NlCAR1TcR72y8
         4fJg==
X-Forwarded-Encrypted: i=1; AL+hErFhS8CVuLxJanlbNSyhK8N3RCiajU81GL3g6m3DCH6b6uXxgneux74CGNcWPh5WlVhCDOii8Oitng==@vger.kernel.org
X-Gm-Message-State: AB4q+uE56ByTggsqmd0231DHPbo9yZXS5HgmEmPs60mUz5kGsby16tuP
	6a5n77/uVbdvZxESPc/qR9nFMRckUnTf6Xru8OX4K/EE/0M8Scgx0COH
X-Gm-Gg: AZFdTZdXUMmg17c09i0cyaslYklaiJ1q89kKWgeR4mTBcqkva+Si0ypG+ANdoKYI8B8
	m0TtPYSdIkLb0OfFtywFFOYrgzvApElkhBxW32hVpztFerD05xvsHVlOiZuwgP1in1wp6Lqb65R
	zDhUA0tO1ZW7Y4/7gi+FzIApZRlAtZYeNGxx3hTnrikK1NvGDz+eRMASPUysl+766sRAmJQwimB
	EnZFVUJSeFtwHXcQSnq4kxSkhecJXmVvSSEf62PbI2FY7aPilBOXuDfHjautyGzXD6Cic7Ro3jU
	YwWCZArIuFqAAgUh2T+/BDNhVSnhbvYR3Ovx8Zt/DmSAPsoJ2MBn3CujI2LUxrW1zj7LhVdrYoM
	8wzYsHtNifqLpbsd87Yi0xnPY0k2wPXDrixsKNrgyeQopO7GiZN10QyD3F/8ChAVVchnuADDbA6
	SNHI3yZEzadjnB2VwHObnKrJrbr3oRuwOqY61vb3nQst1ikyIG5SL2qLQoWatU43DKg05Am0Vw/
	clKnVFEntD+RVWCli0NjVA6slHuKdhf0uU36f2mHEJvEvyrnxyeR3Ez2oLGmnELTaoZUIl9F+N3
	6Vp8+LjgfQJHKowDqsGi2V/s8iYMPZMOJlUyGEJF2/AYsF2SOne5wKfJB1MdyPkEKAepedvViCc
	dEIWZZGZSczhXam3v
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id 5a478bee46e88-38b2789b702mr58225964eec.17.1798897330445;
        Sat, 02 Jan 2027 05:42:10 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm109715292eec.11.2027.01.02.05.42.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:42:10 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Andrew Davis <afd@ti.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Michael Auer <mick@yoxcu.de>,
	Prachoday Sutar <prachodaysutar7@gmail.com>,
	River Zhou <riverzhou2000@163.com>,
	=?UTF-8?q?Matev=C5=BE=20Stopar?= <matevz.stopar@axis.com>,
	David Heidelberg <david@ixit.cz>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] power: supply: bq27xxx: add the TI BQ27220 fuel gauge
Date: Sat,  2 Jan 2027 19:12:00 +0530
Message-ID: <20270102134154.841c551bf1a3dd4e@lapis-mainline>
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

This adds the BQ27220, a single-cell CEDV fuel gauge.

Two things differ from the other gauges in the driver. The overtemperature
bits of BatteryStatus() are bits 10 and 11, which gets an option of its
own. And the manual gives AveragePower() in mW, but the gauge counts in
10 mW, which is what the driver expects.

I tested on a PamirAI Lapis One (RK3576) with next-20261229, with a full
battery on the charger and discharging at up to 860 mA. Voltage, current,
temperature, state of charge, remaining, full and design capacity, cycle
count, times to empty and full, status, health and capacity level all match
raw register reads. The average power matches voltage times current:
-3930 mW against -3931 mW with all cores busy.

Not tested: charging with more than a few mA, a low battery,
overtemperature and the GPOUT interrupt. Data memory updates are not
supported.

The state of health patch and the BQ27Z558 series add to the same tables.
I can rebase on whatever goes in first.

Utsav Balar (2):
  dt-bindings: power: supply: bq27xxx: Add TI BQ27220
  power: supply: bq27xxx: Add support for the BQ27220 fuel gauge

 .../bindings/power/supply/bq27xxx.yaml        |  1 +
 drivers/power/supply/bq27xxx_battery.c        | 51 +++++++++++++++++++
 drivers/power/supply/bq27xxx_battery_i2c.c    |  2 +
 include/linux/power/bq27xxx_battery.h         |  1 +
 4 files changed, 55 insertions(+)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

