Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920509;
	b=nBM4XchF+nkYyR9YnOYBXNCSVum6g1LXu/W2eFUl0adJJUB6m8UG7fHWKKhv9Sry5nMD
	 FOHGPrixam9H8AvQitc5IMA0lqaDP2A1jQTms5vMeYpXRMxUvgW7Vo9LKVmV+GiEx28Be
	 Iwmv/m+eviWe3UQY+4lcxZS8wnc5AV7M//C+imYIiWUA24jmEJFeJVwZe/xmY/qe5RQD0
	 iBjPMLVJLlG5+gnBU36FShw47qCy24XJz11pnsxgQdu67vWCi73rrhgFB72EI5y6EljKm
	 aSrOtHoqV2uM0AY6EFszFjWs0GZaCNhg4qnxcIktYn/VZsddUiINPnsZHroJ7kAynrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
	b=l5wLUaDeBNKqE2oSHfnIgiWVp+ru9ej5GRq1wiesW4YOrkjI04uwDmM8nn50hGaWQNYl
	 nDIkHZbkR0R5WKMgGgwBIegrWWDiWH1kl9RbQ7e7Ut9++pCBuSfLTdhijvOrRpjsuzA8o
	 phKXCrJ764dQfXxQax940Gw/PM4EjpOjw5WgXwxFBxVl1dz6sneF3cLd6ZccD34iw9tbr
	 8GeCXS4y134VNBvFn1ov9AGW1foNKA28ULLS/2GFUcKMSM7n3ZVN5sIqePegRRDecq4ub
	 8UDprMSJ7iE5VdJUmRV0tRW0Avj39jBm7Y/MB7Mj28MomqKNCxJXwRyCVJFgn3EeFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN5wmtOr;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C30FC606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C30FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN5wmtOr
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386ab9ab619so3921594eec.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 08:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920508; x=1797525308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
        b=FN5wmtOrtd/fbj8iDRM9yEihVIwoOFyiSi0og1AimTCduHqDBreGGCnXiAMMVwd7tO
         sjgu9bIQCotcZ43qNY2r2JMcf+AeTXTaPDp5R9NlCXuRkU//anBO8HiqYPbhOY9KKfXj
         JwUsXb346K77y/SDFzklaffrCoK4VqEOe+bHpv6LyWiH1xa3+81phccTLdUC2bpahQfL
         YXWa9l6TbZpM38CDA2KrOrAy+iAymd25DV+av5FZiy2yru3DGZFHVNhf7/CxFd/P73UB
         snWRa9gLdWtpeFMZdifpW//vylOqjm4zHtQdybyKyHTly3DotmAP4nOfkg22F+gHs+wJ
         3+sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920508; x=1797525308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BfnEymCp17J/b8a89yR3WOMa5xAs8fANPRT00lKF5g4=;
        b=1pwrUBn1boARhVJPj6fnrg/qclSevXJYhn1gfVfI13kaKA83b+j4FreCl/njGnoQpW
         r/eUEcINGy6HHfQVeej/R2urlp6g8AOkos7zwrU/BbRb1bptZoTiwi1e8tfgikTyTcA0
         NVni/vJT5/5y2FdZAIO3Ec9AtgpkWFrnne/sK7LTh0zOMUX4L6JMN3yY7sypN2bKcXr9
         w6vf+eKDLxPpTJiswhbSYbbXqBp1nbGVArqH06yEdO5xShDU8ugugbg3dVHF+ZEgvW6t
         v/RI//I0azHkKlKvBEXeYBCwQVaI0qGSDcc0tXajI1TM4EuFCs04pJP1usuyM87ZZZvc
         QiqA==
X-Forwarded-Encrypted: i=1; AL+hErEdYatFmJ0mVIExN1YK+C+s7SAfRUJpSyNIwCYwPEJ0jjRnJ0LejXG6bmIwbT+Dtbdp8kaKwZFtkw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdEV5+VOC5zTSzLNSU37GKM/9Se+HnM/YFElRi+EF40rTvmchm
	5BZ9UXsjZOpiGVtuQ2RksChTNL0X3joCivkT90VmhYJ0hMZh5i0HdYeK
X-Gm-Gg: AZFdTZco06y/To0Grs4Jz5SDbAbmHR6hrvEPdkSCFMQobDJzpJ3vcqHapkCQo+Ee+/e
	6/oDwaPkmfQxaSFQBYi6LsQdOV8zUSO5Oj864oK7LLkdFslR3yNGBsMBCNeMqel0dg+BFpinIyF
	X0U1nwKvFBlU6zXupzLyuizXfojJSgk9j0kJVPCgtEoObED46ZbUUoUTQwczK7nPSkEePJw2xu1
	jzevXMmFe4u2MNiQBBUwR20FwhrglnCPgBDX8cUcinWHS70YQSplHiSWxlhBxZG10LrPHI2XFuU
	L9PIdMydgIbPbwG8qHjjVTVUU4OJdUoef8qcKhNu5iUjvPWWz6bk4BU4Xrd5sYc5etq11aYM1Ta
	iZ5MlqYx4mTMqf1blHPPMGMQZATz3vCgHvzR41JbK2iLPuN4m4kZhn34lqBgjHmoKzBEicRM6EF
	HfUzNK6CrIiTy6RotG3dy8uH4PKTVB1ws3X5jsUkeEjlyAvplYe8t4baH4+8SxwLUIZx5bYev9m
	bjmPTgkS9RkGe8P64bBWFAmWYKZRrzk3p1sG/C4c/QZH3Lt6a/HUezIZhiDi+Qj3qDANVcabrXh
	plycmjmLQKo4AMezOP29aOEs4Z/rlrc8gyvqvZkxTLTlwHwC1ipIUxnJAxRrc1i8+NuArEJFWE4
	=
X-Received: by 2002:a05:7300:8cac:b0:383:600a:4577 with SMTP id 5a478bee46e88-389bc3749b3mr8377410eec.23.1796920507693;
        Thu, 10 Dec 2026 08:35:07 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm22636391eec.15.2026.12.10.08.35.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:35:07 -0800 (PST)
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
Date: Thu, 10 Dec 2026 16:34:47 +0000
Message-ID: <20261210163450.1573095-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210150003.853955-7-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-7-jerrysteve1101@gmail.com>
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

On Thursday, 10 December 2026, Jun Yan wrote:
> +	if (manufact_id != SC8886S_MANUFACT_ID)
> +		return dev_err_probe(dev, -ENODEV,
> +				     "Unexpected manufacturer ID 0x%02x (expected 0x%02x)\n",
> +				     manufact_id, SC8886S_MANUFACT_ID);

A data point from a related part: the YourLand CodeBook, an RK3588
laptop, has a charger at 0x6b that its vendor kernel describes as a
Southchip SC8886 ("southchip,sc8886", "ti,bq25703"). Registers 0x2e and
0x2f read 0x01 and 0x66: the SC8886S's device ID, but manufacturer ID
0x01, not 0x03.

With your series on 7.4-rc6 (this patch's id-table lines added by hand,
as our base still has the older table style) and the node switched to
"southchip,sc8886s", the probe stops here:

  bq257xx 2-006b: error -ENODEV: Unexpected manufacturer ID 0x01 (expected 0x03)

We have been driving it as "ti,bq25703a": it charges, and its charge
voltage register reads 0x21f0 (8688 mV), which decodes the same at
16 mV or at 8 mV per step. I don't have an SC8886 datasheet, so I can't
tell whether it has the SC8886S's 12-bit charge voltage DAC and OTG
range. Do you know whether the two differ beyond the ID? If they don't,
a "southchip,sc8886" compatible (with "southchip,sc8886s" as its
fallback) would cover this laptop; I can test it.

Thanks,
Weihong
