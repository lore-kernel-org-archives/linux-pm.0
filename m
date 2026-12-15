Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351054;
	b=LLu8eHUKJI+PHAg4/YDFQtD6rKuJjmP81IKY7y0CX9Zy2zcbGl3mH26/tN4igk3lhGUa
	 Pw+bUX3Ud4Png1aFR/SxEsg/uCS9acZ9xPQOo2wVcs+9PZAYHgtjzKK0YwhGK5ZmvMK57
	 p7e1B5pWhlphHU5oVf9ZiGuUC5ZR8skgsUQBpFeBleGfK7Q9ul21BlPBX3vOHT+T5tFAk
	 J7KihQ6TUCcO9ANcCZXeLZlqmk+sEOVub5/L70MN0CgGY7kC/Tk24rvcJL3fGYy/kvqcy
	 kmoBEyAhUr98QSaYwbYnXMdqtIfxusdlfJWlAFflcS0K3cUiIWm3TRluRf6Ynn0zppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
	b=1NWOpbzoC53tHz0qWUahxw8iU6s7duiw9etXxwSm6oLJNOQXE56VzIOi7oU09LYcIZP1
	 HljTerhHTpwIA8JF4w4XGTCRB67QSVrcB1V2A5jaUla9HME5lPx4/zMvI/C3Wa0lGm7Pj
	 HM4ii62oHzQQEpy2cEx4+sLuTFDrMuDYEbCCVRuI++z7YeSCuWREt5+SzXxCnukZ38kpf
	 2f9lxd9d2DLMQTe+n4w6CW1H0fOi2hPQ1AHQEA85i07koJjRRAzAeyteGt0kKKmG3lDVv
	 +oij6wmN1nTEpYBR53c6hT38MAlhIhFg4iA6YlIFrSdo1K8ht6nDocNswcvthof7yDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lChw8/ZV";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE44606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 16:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lChw8/ZV
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so2105974c88.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797351054; x=1797955854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
        b=lChw8/ZV0nH51e2XcF/YUjbkkEUYrssib5FXB7KF+sIQpWIQKL6S3UhV/tRKFCgL1p
         O6XdpdSFE0NW+3XbVQcJBcynx8b4LXw+X77kFE7AAt0qsz/bJ8/ScNVCcwqPCDIaqDAx
         XU/WIZlC4H1kY7ElbhXnJRRDNVfqgRHxWrqwX7SP3yTbhYsiyr3MlqxfMaW7NMrnrczb
         o+o2hJofi6Fidk/es/SfQOydf64sMNWTq0fz3aFrzNRwkca+Eug/zKeslvmXs7T6wo8l
         4DtbvjwietOxxUH+TG+unyC5d0ECuABiugtMybKVSLfil1HeZ+kXBfIsAQElO3AZJ3zn
         jdRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351054; x=1797955854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7pbDLXpCe8Xhs1G67ZXfw3o+HXAn+Q6VwcBmLVcscyk=;
        b=DPeoGcyXYum2Xx6Y6SxRgb2ymnYujNiEaqr9sOlTLTbi0JUNqoGJbaHsOvsBVqJCMv
         /XncRwWsZx8Slo89akZ661h2qLxoqVSSl2f7WtHhSn3Elqh8RBpq2Jf0433pvG7KNqOb
         fd0ekkroX3Hp45kUpfoQPRmkBnkUBpd6lpK4KsWWmCOxmtDLcnb9kJFwmyNfmXccfdx1
         d3ZVOvUvz/wYeQHR7ig45MRywM6HCBaGhOhkMpCDRWhwcn4WY1EU0nQOx2O/DAAsyjje
         e2btRqWE9dHJ4fCHFFG1o6Cy5dyYTayXStI3u1l7fRw6aEzLpWG/2NkkW9+xMADcPD15
         xc1g==
X-Forwarded-Encrypted: i=1; AL+hErGWjx6OoRtBfK8oHWzWGvqAHC0VbsCQzsE/QdVs1f1T/YF9rNFVC+O9LyxQSPypvwxM1Kjp3z98lg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUGYRdtMu0vGHtEf6ZYKw9fEU/HJWNia27nWwIfaMGu65bBUGF
	CM3vWEjoGqSC5rRAkdQyCbVK/oQj7/EsOgAoJQdQg9YntPCBQw8AiRGS
X-Gm-Gg: AZFdTZeS1/QsMR5s3EEiIgLEWGNo0NcW0F0cW+GiayVsWf9qmK2IioqXOLQBcRyndJQ
	HxJgB/xR60c1o2EwIVnXiS/vbjoC+go81l096KDBagEf6pl2y8anltjCSL7mduKngGdgmBo8I3C
	5FKIGSgGiDYcKgzcSLrjaRDm9/rqVPZA8GyKUo4vAucg+HP1DZstkbOgoe63rvM0qTz7Nrz/u2G
	6zD7CT0NUgSbe879ht6VRuSHQmwW9E3MGAJOSDFHQFz3kE9raqiZo62gldhBbXrf9rvrOWFqkJo
	kupQbGgHhhLbnX/wYFvlgmqW8vhzl9v03bXq1a1wPbJOr2X3UqP1ppM7T31VAw8SSlZ41NaIfQF
	uf/jejdJ9ZD6M5aA+6I1EOVj0E7Z2Nomtw44Zv0vInkojt0tUg/TYoLWfIoj89ULQaux/xzEmZt
	I1B5Vt4eknT7HMTAPrirWkUNCHTSnRGSM/Dna7b6wMrecw0JvRkbVJ6CyTplZdnBsQYF5/5H3uV
	+l1FC56kiyi33oIv+bGPR9creJMXRf899NjJOL9JQpwiswln21Ppmh/FpKky7KBBtNZAg4q9Gto
	5VYtWuLIwELE9VYdSFBft0FMkAa2lq5J1eBGu0L7TERfutnSpyHdjxi0WinzFroK72nG1BT89P0
	=
X-Received: by 2002:a05:7301:619c:10b0:38a:3dcd:159e with SMTP id 5a478bee46e88-38a3dcd17d2mr3179090eec.31.1797351053506;
        Tue, 15 Dec 2026 08:10:53 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a4bf343b5sm2060113eec.15.2026.12.15.08.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:41 -0800 (PST)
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
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
Date: Tue, 15 Dec 2026 16:10:17 +0000
Message-ID: <20261215161023.2055073-3-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215141210.617139-6-jerrysteve1101@gmail.com>
References: <20261215141210.617139-1-jerrysteve1101@gmail.com> <20261215141210.617139-6-jerrysteve1101@gmail.com>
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

One thing from the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators
node, OTG never used): with nothing in Linux writing the OTG registers,
microvolts reads 1280000. OTG_VOLT (0x06) is 0x0000 and ChargeOption3
(0x34) is 0x0030, so the range bit is clear, and the getter returns the
high-range offset plus zero steps.

1.28 V is below both of the SC8886's ranges (minimums 3.00 V low,
4.28 V high). With "ti,bq25703a" the same register (0x0000) reads as
4.48 V, the bq25703a minimum. What does the datasheet say the output
is for OTG_VOLT values below the selected range's minimum? If it
clamps, the getter could report that; if not, probe may want to program
a valid value. I haven't enabled OTG to measure it. Here it only shows
in sysfs: no consumer, no constraints.

Nothing else to report on this patch: the regulator registers and
stays disabled.

Thanks,
Weihong
