Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351061;
	b=wSn9fC9gHzFeNa27PB6EFNKHAztAk3P7YoFpjGGxN1pxcJ1l6OJenRFiTAQ8t3Nthh7p
	 mRCyew/RDBUN/6E6hP6bwygf8D7lf4ymoYmh1dE1G5wTQvdTY4xwQN2+DnwTgq5zZGamU
	 60YCfADOV5LnGqaMV2dLyzu9DVTe+mqIQO2shlDl3djtDYq9lm3+lK4HH9nlZR+QjiXMi
	 6U1XtK99sOU6rgIZDXKKCyi93BgbwzQDYovHqKm4taeA5wfq5tk5N0QKFZd7C9O7R3Jtk
	 gd7Nwe/ZJ+QFhOIIav6ryl3gaNci7EI9Y53eixHfO6mvFOWVANTGdoMFwGqTjIHAyFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
	b=Ac/A5oLEzqjRaLHXMaiR5KORxrxolCvxam1VEfM0Aol8Iag2ux0eel77veAhAUoX2hYF
	 b3zbAqXg7gcH63NHOAeC1Y2zJVPBCjpOJBwg2CgiPiHqnONZTEANSXkCEQDhvbfVlyHcI
	 tdbwmEjyLCR6uLsLsksFVPPz493jQGCE3OPsoexNrHWRluxbI/FW2fhkWjMbogFdECcUG
	 8xGtPqcmgtUR4MAxpcOLjW/bSdny1cV90xEADiiCZTCUCyNASfW82rP9F0bTj0JFxOeWk
	 nOq/dgKCIc45CpTGFoXVjWzrRPWz8SL4CUpPLDbwfzYCtuFXBSm+Vrhj6KaQEspoUFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfq2Z+kJ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5727F606A332
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 16:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5727F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfq2Z+kJ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso1278919eec.0
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351060; x=1797955860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
        b=Mfq2Z+kJxtDcd7ZFZU74RFCje5YvHcRiGAaZ2MasQVWD/XwlIphiRTvEt5XvB1l7Pb
         qO1umdTDWMfSmRLKg1OTroouFHNxspfoN744FXrm1D3oUzt94ZT+ECdQR7Mx0jmPQC3X
         8z6KrJzcYafEBg5mZSbFqfzyS7JJ4ikTN/9C+3h4InO8Di5n4IOqQu9k4v/XMTVmlBpe
         9Hd3uFPsIgWa0gsjOxswMjZ1eAJqWG6l5J6qJY3ccTxOaxwv0VgsDU40W6jiwyWu/nfA
         wRWiur37W/jLIrHDfXXdx8aMgvt4PHHQQPbaFZuAr+20ofSLAQRl1NEVvrlRCSkOX6pd
         X/Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351060; x=1797955860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W3jfKerRnJTrKX/96NheOQaHsK6WIt54mECVRR/4Q6A=;
        b=2EwXBbolw2dYM8kPJOu3X+MoFIc1aZY8mW/RHiH18IVh1x8qaoLg999a7VWcZwhKlm
         wLRAXZZlrJu+FJyUazUgCaQFoPYYhqIqmUnPXzkqhkecMjkeQC5SYud9kPGlAnCF2CyW
         9idAu0GsQFA95PbEjJ6c/pZ5Wug9fbzBeYtfKnicIBV8r5+DqRgmQSxyLinTpJ0r7DUd
         S9SFeSu2dHjT1NHW4Pqh9ozayO/if/Swu/ZOGvTqZ6Lszw3CEAVJH3ih6L069xK+mieJ
         M1E+ZaBaRnX26yB0EEzbDtxHdWfEl5WkziYnk7/ODe0xh+e+4bxr0oRxcwPYQzNMIAUU
         k+EQ==
X-Forwarded-Encrypted: i=1; AL+hErHo+LvBN2YDivgm4/6t7xGZTtY6mCdF0ePbF+3htbRh8kw0I5noUXXga4Yjc+uQto8xhGtHLYvfpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG8GUmpJhjU73pLM5da2yypAnnjA576QTuTqZHW+9xxtt4lSqMI
	UfNv0jGCSJ20oLFGqvWDMSvdmhAwiiWxwMY9DvH+R1Sx1sIRT7LlNbgI
X-Gm-Gg: AZFdTZcvpEURp/79PqnNX9JDfLyKp2QzzZeRolG2qv0Nar4EuoF0wJOJBiV1ZqO+M4Z
	1caFiimSMu9E9ZHH1L753KnP/jxq8ptL9XydyHaaCMZO6XLAewTWJL0PMcV1DrVkFZQbSSD2vj7
	6RXU79FI6Ey2H3bn2RulQr149huaTCVxu/ET/3caYqfHInAU2RwGF26Z/ENNG8+cUmi1sINabNJ
	Sodr1mz36WutiqQt75/fyVwBvVa/5OzXQymFp9WbrOyw/U3nYcbwhup5IZ8DKupDOg25lhlXj2F
	2WI2yfiAbvxoHSzQyuI+5CWNXteweiQcUX+2rCrI5ZIJIuvl8xwSG2rJ1rd3frw/8kJilJpuD/S
	WRVApyKW9woDfbb8sjUm/MjSe8LLbIr8BUaADjV+VSWLtIPNXywadAv1Y6oBqGdj/SgxlIRBlct
	gFuySIfDHdDT33b6Fa2XY4juhZ9/t52WesVfalA/EEjCILFqd4UIxw8+0TypZRCLhgUxSSMIJw8
	52+U9j2OvWohasCeOMkVBy4v4iEpjXn32NE1k0h6dAgPa5yf9J/AqNXKOsRjk7EcpDwVbmc8J5e
	8CWFrKks4kflFOQ5klMHDfHUtWiY3ZlPFkSGzV8kzj9tiMNnS7AHAg3lSYAEsbgaLd3PKg5u2cs
	=
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr14019120eec.21.1797351060483;
        Tue, 15 Dec 2026 08:11:00 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:57 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 6/8] mfd: bq257xx: Add support for Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 16:10:18 +0000
Message-ID: <20261215161023.2055073-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-7-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-7-jerrysteve1101@gmail.com>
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

Hi Jun,

Tested v3 on the RK3588 laptop with the SC8886 (manufacturer ID 0x01,
device ID 0x66), on 7.4-rc6 plus the laptop's own patches. 6/8 needed
its context fixed by hand: 7.4-rc6 still has positional i2c_device_id
entries and {} terminators in both tables, where your base has
designated initializers and { }. Your + lines applied unchanged.
Our own module-alias patch for bq257xx_charger, which 7/8 replaces, was
reverted. REGULATOR_BQ257XX built as a module; the devicetree has no
regulators node.

With "southchip,sc8886":
- The new ID check passes (0x01/0x66), bq257xx binds, and the charger
  reports "Southchip Semiconductor".
- Charging works as before. Power came from a 5 V USB-C port (no PD
  contract) with the DC jack unplugged: online, Charging, 0.19-0.26 A
  into the battery. The limits read as before (2.496 A charge, 3 A
  input), but charging at those currents was not tried.
- The charge voltage register went from 0x21f0 to 0x21f8: 8696 mV,
  the nearest step below the battery's 8.70 V, where the bq25703a
  layout stopped at 8688 mV.
- The charger and regulator modules autoload.

With "ti,bq25703a" the charger reads the same values as before the
series (Texas Instruments, 8688 mV).

Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop

Thanks,
Weihong
