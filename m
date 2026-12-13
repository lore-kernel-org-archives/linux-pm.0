Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143478;
	b=BgTpKgkx9lG6uLhGVDzhxHeOKcZJFEdhBgdzw1NP8+ZMH/mQ4iuU3J1+7DLcROkjVapK
	 CbqfTALByzlCqJETLBEg9seLIhnS3XqXNuC1bocmm2XpCwWRppjZgUO7YrjR3d8VoBGzt
	 g0sdm48SSdVYrnRHxb1mSrJG1VYAYK7bXIYkpWdkX9l5DnSO3DJyhZUwDWEIUoD3Z/Y2+
	 COpV1OyIUqG6m23Qaad15EyF/oz2eFfY1cM7xEP5mu0MZrc5f9ryxT0GXbRGtKc2aDkLG
	 heTjjrJevjaIge66KmvEy35raw8JkEKmvLhr7gJFd0zyp1MuCaqFzI6WNX1CLj3RoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
	b=z9hUVAyteHoTuhMxM+alVpIZzxnZPMMfzrEzUCEw9cMk1/ns3tVVSySNtCTPywLnvwXP
	 7LMLT/cLPjOsUektuVpV/F3deOHP6C+xEcbm1quHFr5QX9F0YB4ExBTyDW9w9WWQ2KqqZ
	 pAmaNhEg/55eRHE+1JkS/w9JOiF7vFmxCy8Fny3sQi6Qi3pr5waXd7bPSRdYqut7ljQHj
	 Eq/S/zaNeUW7hgRPEiCoi8hupRxtXy874JanuIlFJkUiJi0VeX1ba0V7t+Rg+2bsXsznF
	 THoreZArtm2UA6wHV8jfvbyx7RMPD1qmRTyZrjDgKfm6AWGb+OC6Cagxy1yVJRTFY+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2AClZnx;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE6D606A31D
	for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 06:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v2AClZnx
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so3451457eec.0
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 22:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143477; x=1797748277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
        b=v2AClZnxf/ZW961iJrYinCbe3elqGQ164zLVfIHjdKpJDDk/1f90N9JQRZk2qQwmj9
         MNKZDkErrcto38Ci33b7JWCaJ4qXzwAVPwADYM1frbNzhUrVHnv8Fn1vAhut6ALnGdGR
         kzhdE5/MWOeo+w+nOf6RXA9VnjSp8T0/5aPwtf6xe4/9pIh60IXyG611Qm8q0j6aP4er
         9FMXmtGz7fCC5iJAynWOZe1XDSnK093oJcw12NHzG7Ecnj82YVy8W1KP0AtwtReFeQCH
         pI+rj5a2Ko9ExyYLctVuGXVBSem7voeb8HbtbFtYGTQJSOPjr6AetNbV6whsTKHhePKn
         DrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143477; x=1797748277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MLrEHFBU58UnF+3MNOfvf+Ej4yORahafY64ncuRRCE=;
        b=Od09YuFzQFnxtEpbCGDykCUvVjHVHIMFK5fM89VcytYj1fbYqVbAy9mIcH1tbadaRB
         OG/ckfX9r2gbKck+ALcURgVZqJ+f6iaDFA7MS8D9RN4q5ENDLwDTV9EfEOlhfJ7pmfqv
         YZKwYPMot+dl/dEOjDfadTk9tf24HWkFBChajRAqd1dAIZrHOZiWxrLfO1DgUIv3Shm5
         VSsgKJt6LwtFBmeiwbY//jYfOfQAokqnVR2x3I8nrLXLzYzODn1Jpx4Phuw+a2kYClY9
         v6zMyNnrRHRVHMq0Ch3cmzKX5C9sMLiIPhFqQZsnsuLvKBB/CEpUXO47yOHHJ+ccWpL/
         kukA==
X-Forwarded-Encrypted: i=1; AL+hErH/f32nFkip1WE0HEMUERWvAQD9YBAb5vTHnIwGZWS0L8V9UwXfR+S3IwbcDSS2xMi9HL6n7xO1Pw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1gpj0vmBcX0IVN7krBg+LSQYq86nA/wkGzNMQrRx7t/UdmQLq
	0HtyTSHb4HhiaMZOSF/9z1OiUggC+21BHq7ut3ruhTnnucOkHUrU1v1RWXorRdYB
X-Gm-Gg: AZFdTZepQjnUZpbcc7y1ICdbdhkZ/Ncyn3u4xQqI2CRE8ik4iHkWxS68P6RiuSk/ApB
	Y8gVMtybS3OtdPIO3CHeJzvs1qb1gkYx7tgcwrgY2LDJP1Xcy1P5L6JsG0WZ/KYA8jBcUfTi5mP
	CRyS0plJz+LYczwCO++7ShbaFB/DlwctP3t57ELyp9dCvgGUf2LC9XvjXCydxaZubJi5bvh1j22
	iz6Sn0zo2zC5zstH/Ee3M6f71CbMr1zDF8mfYmP/NpspB7H97F7Ao6cafzI8EDsZ4i6tMc3ICAb
	ZuTF8Ed0lJsKl2lYrMI94rMJh3SXRBLZMZxZnNcqDfIp5eQf8IAj3q+5DtSMcNVWh2NartHmoFR
	iID7HERqbdwYjfu3dAgpHP4PUDLrqXTXF7Ixiq57MneO3kkCsXIny7LjnGtFR0BQCJVPI3dCbZy
	ro9jGz0Acs5W0G3eto2vR9lsQSkczhlHmpKigjkGCcj6krn9hPk6mINvlPFTv76GSiTINluG9rz
	/c1Xh3oYYfvWHdJaClR3gs9EZZ/mBf4F7KRBYPbo3EBr4As12yirWvgfeGArtakeTWUxQ6iQREH
	NIxTNwc0gDbflx5oTBMsllMHueY39W2vY/GqghtlDikaw3gg7nZ3A2g+5ED434nhHWk9214JAvX
	JVmBQ2ByBDa6opGqYw0Ea
X-Received: by 2002:a05:7301:6787:b0:389:b843:d67d with SMTP id 5a478bee46e88-389fc804e23mr2865546eec.4.1797143477157;
        Sat, 12 Dec 2026 22:31:17 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm25165238eec.6.2026.12.12.22.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:31:16 -0800 (PST)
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
Subject: Re: [PATCH v2 6/8] mfd: bq257xx: Add support for Southchip SC8886S
Date: Sun, 13 Dec 2026 06:31:00 +0000
Message-ID: <20261213063102.1815983-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-7-jerrysteve1101@gmail.com> <20261210163450.1573095-1-weihong.guan@gmail.com> <CADOC9A9oS45dPRraMxDZWtPi=DeH70de+cMdAhCSRQ2dc+usVA@mail.gmail.com>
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

On Sunday, 13 December 2026, Jun Yan wrote:
> I'm happy to add support for sc8886. Based on the datasheet,
> this should only require adding the chip definition and
> updating the dt-bindings on top of the existing sc8886s code.

Thanks for the datasheets and for going through the differences.

That explains why charging has been fine with "ti,bq25703a" here. This
laptop doesn't use the OTG output: no regulators node,
REGULATOR_BQ257XX isn't built, and EN_OTG (0x34 bit 12) reads clear.
So the OTG register mismatch doesn't bite us today, but a proper SC8886
entry would let us drop the bq25703a compatible.

I'll test it on the laptop when you post it.

Thanks,
Weihong
