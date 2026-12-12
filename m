Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062837;
	b=YnF8zEYKrfFS5RMoie5GXgiorJg5cdD5kjVoBzw9Go51dMDSIA0yeprfLt9sDGdTVL6A
	 91vFfxkb+a6HMndP0YrlYhEbVYutttGMTkuOhWmyLkhXqB4KSw8alIfdb92MPq//AuEr+
	 vzc2hWXtnUR3mDZRKRwRzgOaF9mvoA2EhICNCJIOsSokoNCjQWC8ZCG6AQ8UxZh2YA6d5
	 9zfDSP90169l5K95ia+PoUTg7qG60qf5wRFWNUvJkSF78XptmuK7VqtwbL2YgAFI72Lm/
	 DiVPDqfcuM36kgLMUOP/+w8ulhuyS4k//bRpKO4JjR7Ft+7H+87/hyISHdm3ViiH3hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
	b=DM1qgtSGQb4X0dlZENX1RDhuHEUTo/W0FejMtQlQE8r6FcT/tO3++4LfRxn2VrPsjYvl
	 z0rkaC5KyZPCloEppKwii+3P2gyaaUwWBFxJV7dKhypkPp9OugKJL3pLdHlwfAQ//TAW8
	 cSIBhkvBLXb6ofNGcuxQi28I3NUJU+EewWBw9FQXMLSj9muFjJPhnhOF3KYj5MbiBctSz
	 DN46pU4ckBFfzhv2i9HKPtgeiwim++86c9INArsgx1b3qTMqaMAYlG5tzG9TPkAdHfKj+
	 Z14qE+k2kquyXomX0uH1eXl9xn3rWAE5xrVJ/8u4HxHrsIKRxQ83QtZRBQQvAgeArPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATpt663j;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1285606A325
	for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 08:07:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1285606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATpt663j
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55ae474103so267478666b.3
        for <linux-pm@vger.kernel.org>; Sat, 12 Dec 2026 00:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797062835; x=1797667635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
        b=ATpt663j52bxds6v5nXbp/Pm6bX1PG9e6nwpT8qNU1Hhl/mbftMRJ6LMAb+KquqhMG
         19W14PdEHmFgXz8oe7kpBMMk/fiQWWFSnCMPJ4xbiIzIXsd4gZXGEdTGhqr4SxLC7JEQ
         dNxwsuoimLo8euYJzDx1/LCbUm1UdfEF7EJgtYNp63g0QG35u3AuvA3peLRaX0VfLPji
         NWftdLHCQmEFqHw9ck2D+gc2d/KSATD8cRu7UreZNLvxVoMD4nmW1LEXHR1TujciJqZU
         O323YXzkF716qU/kaLgdDfN0Sh90SnUrJRDvmaiDTLKlqhrHNxVbKzEG6jjKE8yoAOzz
         X2bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797062835; x=1797667635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G6k+DZQKCvTEWiztQ2FW1i7BTnzeGi0vS2w7r85CXXY=;
        b=ylfLCH6gGCbZF4+anEmEA5+5IYn6QIjcK3LDfWquvDPQ7ACrJPFavohapOCbMmNFSi
         NoPZlAZc8nr1/2qeanvBv5292GJcj9p9PDFeiduN7WEpyo+3G4QxPt+VWsCaRjTfOu8D
         bTS5tcfBx8H4gyQWxFEmyxB/swg6ph5aVu53HQVWELR3I9yWst+W6bxvQx6e9fsTflfy
         a6NcsHrthPLAUmF7lOaKcExbzDz3JKNlw6s+xWN0CQ6LEk0IGKUv8DmTCqS29xSLc2ci
         NAaKrRzWFuHWeEyDDZGru8l8f0APXM5wxll8W6xTUqRVVZFXUyWmQi8ySFxPUUe6Ng42
         TOXA==
X-Forwarded-Encrypted: i=1; AL+hErHzYe0G7/553yrcm9aSL3kioBN5YIVvF61zSGpqf4Eq34OHACnzNbhcBTew1bIrmVRI7AfBCXB96A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9b6yZN6WdeRvmCKbPuAnGJ8UrtooBVif/3avTSku8a9ib4Qvdc
	twBFrAuANk1kkn4Om30s3p3SREM/HFbvZF+0NXwNozrh1Or25/RGn8w=
X-Gm-Gg: AZFdTZdoHq4v2RQaklUh+UmGjsHks3IodrJZWujTa5Icx+lxMvqIVNqwK+z1HILPvwh
	t0mBhoHIa/9pJ5o8kWp5CeT3zSa3AfQzx1eAez4e6Gwczmd+BsxK7fUjTHzpe3RELx10n5SADW6
	l7wHYBHGmT/WNZlu66lV5RysVtkNS+75rTd8z0q6paW/wJqRhjaZZ3sdONX4D7JNfz9VdrcXpCf
	svsS322mWQuSpVtlziih7OB/Ri/NIWNwMYMH1XDIGSB2ShKnD5W4jriZLyxzwDjYnxqpSVj0KPB
	ZKJ6Ucwaf0K/n0vhiYcKxf/HUAdbJSLL8L4+dcD0LQPGhODi+nm5NXSK0l11iWQeZ3eBSaVXGW4
	EAdn+6wqpDMNqxuhIsdZCpNK8vob0huhGRyOwJmUN/AjrNOrx7zlfUrbxr5WIUYpIl5+nX+viV0
	ToS39gCEenaqjLDbX7NLdzhujXH2rKbzqjaUtTP9MSuUzvzjzmI8qMZ9zhzlSzLMWc7btM03ckv
	Nm8MQEzPlhfoNarg66nTgyVxckrcxmgAb1fOEDIlRLz8eLp+Zojh53BNtwkzTdEchelF3YVP9wW
	8msodYmhBbeQWuhqlgWTKWqu3qOJEQaSRydxNV3JSSV1bOYiKbdB5kYDBSbg3t1iLEZwcc9TiN3
	sv9qJxXenGgaqyMFEU7e/w9KfNlv/s9bVrZToxF22VqvbqKsUJ787yfSx
X-Received: by 2002:a17:907:961e:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c55f3982dd0mr24169366b.35.1797062835107;
        Sat, 12 Dec 2026 00:07:15 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d096f0c7sm177191366b.34.2026.12.12.00.07.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:07:14 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	Roman Linev <admin@mswin.me>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sm6125: Add CPU idle states
Date: Sat, 12 Dec 2026 09:07:13 +0100
Message-ID: <20261212080713.27366-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
References: <20261125215550.1834075-1-majidhhdri@gmail.com> <20261125215550.1834075-3-majidhhdri@gmail.com> <4c592ccf-1842-48e8-8f3f-e5c65402377d@oss.qualcomm.com>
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

Hi Konrad,

On 2026-12-11 17:00, Konrad Dybcio wrote:
> You might want to add the remaining ones (you can ask an LLM to
> translate trinket-pm.dtsi into arm states) in a follow-up
>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for reviewing both patches! I'll follow up with the remaining
idle states from trinket-pm.dtsi once I test them on the Mi A3.

Thanks,
Majid
