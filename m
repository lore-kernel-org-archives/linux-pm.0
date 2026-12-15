Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342122;
	b=3b84FnxUtBzFJifxhizSNhLPqeRyJW0L5AFVoSLStvxX/HPr8D+x/da17GCmJSvuQbYZ
	 UM0EdsI1r4/22f25WJAh9G4AtsufG2APs7RBTBc6Xs80Y8MFzmiH17Y9MnCkXuvj4E4U5
	 FYOfMWq+3zKrK6ey+hz3SNgAUUMs8ERYjqrdf1TDxc2gcPAGAx4H9Ebr/cBX5nuLHqXL4
	 2Xw7wb2975fr3Xrh0x4Dp8Tj7fknoRJKIF2az6ZheJOpzhSqbyduXj7sx+Ht7uYiJ7VAT
	 XBLk14L0Md4gt6hSz98Nrk9itY4gw5ykJJiGuVUkvKaE9NAdNVJq2U9cUMCABlXQa2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
	b=R5ABqA/Rk0bMTus7Hzh9QXNdPmRPPdDqXqX2tUdwmDgViuQ+rw1aIVSWMzkHQw2X3r83
	 WkQYO6HfmmdH28Y+tcPPw/CwiId5eC2AggKxvr4xSqHQV0uoh5yoPNVWfcV5g4aWVkOtG
	 unOzs6y3wxEzSc7GyXo+W/PE6T2aiNESVGFF0D3VeUV8vuy7gBe/ov51avwzN0nkrbyrB
	 I9ASfhqU9Npo1YWbj9CWSIDS/I8/U1neS68AJ+L3ZPHS3ZHYOHyyTH/dIhy7MGLvquTvv
	 MBW7SCgRlYtU590AzBc8ax3KcOrQqAy9Be/LLVFI1tmf7/WUW1UUkPontDVPqTFYiNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E9NfSiOQ;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4591F606A31F
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 13:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4591F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E9NfSiOQ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so9911805e9.1
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 05:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797342121; x=1797946921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=E9NfSiOQzcFnVma1p9/b+7MDaOinqt737xyVaiuOt8MkI3LcPWFT13aZ9MrAOK3bUT
         uNu4dx0STqI6P8vhoKyQWJBNzgBuxl6UpD8/7++5N8PbS5gOJY6XbA6VLrq1+oj6LBWQ
         dbCNarByFicnY302QBZyKONSDI1lArMcs+8sxEZQ+I3dLYZRjJcF3LYLLVg1PK02moNv
         l5MfjxlfbCS2JHeH+UdBqcmyJy1XlDRoTw7viaqZZ0xciXJ/NIAqsU1XmMAodC9Yw/pN
         D9dcf3KoNpEeOChp3qe6WCgXosQQiZOI5vt671nL8ZS59sG50rORIcQaLVy9QarGA3R0
         5lWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342121; x=1797946921;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PKJG5j8fAxDJD6zpPO6jaGDNK7HKBgmi3KWhTS6+3Vo=;
        b=ii/5af8P0VmYX4nUTvWlxwJxC68LccyFDg4qPTxCfwigNfwXS8/pWmfNVcUedT8I1V
         o8wBYGU9Js/Z8X7JBLsl4wmLGWhAF7LdqgFoq6C+KDc6H+bMR+VndKmW+masZiG17+AY
         o1BiRaQSvvDRW/oU1BnpippMCUuFEDfzUeHw5VaGb+o4OHRD2RqAC+nKI49/0utsfU3H
         low+a+5UuP4TPX6W/D3TwKhO8lGqh4k4HsBk+uFTVU0LkB4pMdxIDy6TJ/V8UVjwJOD2
         O9SgdkL5CaX9XuGcDFOG4zrWA+V5Vakwvb2RQVb7GFRNwjhmcHSmyfN3gS96CtUUm4AN
         OsZA==
X-Forwarded-Encrypted: i=1; AL+hErGipiLodSBo41roII2XKtYpH2TNPsmBrjaK5sPoX2E8VUqyytARdo3g0YcYUuH4FU0BD4RYSgWaow==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6i4XXXo4oogeddKOy2Z/9tpepx6xAkLhmSblpgWyjDlz76L3a
	vviKIJjoJAMpHPT5RMIIRlpTX/O3VgaiEQLb72EVDKYsxZOzJJAfWGxlF/IQpcBBc8k=
X-Gm-Gg: AZFdTZfPE4um5OWd+51NrtsEoN5bEtw7rHDij+dpFRGyDkTavd9GtRAFR5vksRKLAtn
	lKtXG8Jxb4Ytkdlu5u4sDsLeRdiA+wwz0tlQO5veiXMHXgdXW4optHlLiwylFyAP52MHBIU6bs5
	KS0gRfWwgKADjgzMYrXktxoDukqhg7yt/Zqz+FQ6hYTggvN6kKzY6w6IB+xmjRfEH2qUNfBbxrJ
	+DyvOY+BI78rGvMnh7gCazFyjes9UmC/z3Of79FemPV0pGKJPfmwGbkHQ9dvCf+E4biKabQyWRZ
	nCNnozfem2mPPL6cf9jbQIccmfBwlMXWWFf1BjQNSr74TTTR326YKJUPXIDmwJ2Cqd97uPB0HMk
	YfPYEqJgzM3UL2P2kWaRg/N073PD3PL2MeEh2aF4mpMExTkaYvrnzVLfGcIz/aFRg6kqSAT2Cc8
	t4mquM986lpjAi08v31wx4S7u6T1Yswtx6jrs7GRZsiy8sNd91TYxyuLC8WVVU+RenY03mpJzjy
	s0HgGKkodN5yxApXQLfOdijMt/l/0WqU0a71JKH96OudyKC44vgTIKcXF1rznVfrQEdnFWZUtrI
	7QBJupGRZNGBLK+ygEdIqG4oQ8/wx3Rip0g7ilCMNDIsQ1IyuUtb/ltOZ9c=
X-Received: by 2002:a05:600c:81c5:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bd9136433emr9092345e9.11.1797342120676;
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm71511585e9.13.2026.12.15.05.41.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:42:00 -0800 (PST)
Message-ID: <ec68bad8-6c04-41bb-a7e7-b7e3d620248b@linaro.org>
Date: Tue, 15 Dec 2026 15:41:58 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/7] firmware: samsung: acpm: add TMU set_hysteresis op
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-2-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/15/26 2:57 PM, André Draszik wrote:
> +static int acpm_tmu_set_data(struct acpm_handle *handle,
> +			     unsigned int acpm_chan_id, u8 type, u8 tz,
> +			     const u8 *data, size_t len)

nit: const u8 data[8] would match the ops prototypes.

Fine by me to go via the thermal tree, but I guess it's
Krzysztof to decide:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
