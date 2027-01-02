Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798883813;
	b=oRCP+wLYOVHf+hrOdl1spj5OGa6pJtLPrTSNwkzPHg1LYzGFRF278g53IPBt4Pg8kv/5
	 IOxCc5vnSuORETTe7wz8jpZZty6umDHpp5Lg/liN9B11xyd0l0helL4gbbZJvihMilsQj
	 SvLnnyxT+logSw9Yc9Vuk6TDj+hy/5ezpcgtr8hHictqwhHULRx7YoS7+Lvqyz/D59x96
	 FG8BVciDYzQZaXTM3M7Kfu5SxZDD9B+NaU2Eq1hRuyVPvO13x9625ey5llAuVho5U45RP
	 Ajl03NIsfxcikMSHReDNDRkX3BZytcezREp196wO5c46tGYPcmJh2B0EnNBLWQLOu7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883813;
	h=DMARC-Filter:DKIM-Signature:Date:MIME-Version:Subject:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=64NbfU1C/FXtWs57leLOKzNV0p4a8bqTqnzGR/+PEP4=;
	b=KmXmxVUYNEvK+/whMX/KaQmZy5il/X2SgDrT2Z+IwYxG+96focMQMAYuOYYXxDFvZv3b
	 bEoHRswT33TAUGyrv7pYMEjXOLlApIygbD2234gmCfXkR5N1nCN25trHuH5a6tPHd0v5a
	 OkHHCQ2cKt6kQo4Bapjqzyl/GfscBQRtJlSCrEMmioIMseaZRwviWBrbcCQx9xMhGvZXr
	 b6sdghovmctTA/xFO2B3T+Rxx3bHzY96ZA+JkJPp/yu9ZyhbFjUVv1+cWb8aqg3xew+Ry
	 bQN62RGnHchHQpY88c/3yRcdd5iTYClg7ohc1vfFV++mfBc2Jtj1FRf07vjd/PJFlng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=miliangchuan.cn;
	spf=pass smtp.mailfrom=miliangchuan.cn;
	dkim=pass header.d=miliangchuan.cn header.i=@miliangchuan.cn header.a=rsa-sha256 header.s=dkim header.b=UZnNkRwt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
Received: from mail-200170.simplelogin.co (mail-200170.simplelogin.co [176.119.200.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A059C606A683
	for <linux-pm@vger.kernel.org>; Sat,  2 Jan 2027 09:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A059C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=miliangchuan.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=miliangchuan.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=miliangchuan.cn header.i=@miliangchuan.cn header.a=rsa-sha256 header.s=dkim header.b=UZnNkRwt
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1798883805;
	cv=none; b=GJyIkiciurAVkQkDp46EnXMcwUeSxScbZDA1ZcQ9WfnkJRJcJURzi3+msixXaTTy85wCatqgDQcFqMu3HclGWwX+CL0CQaZgPLlw3a7v+QF50/yQUMU+mfaUdN029NlA1C2zb1P8LU4F9sIZPihpOwGBDAcMBC3BzrtSXQsa1tT0vOG/d5m9v1Q4/TiDzCSSZO58nujyr3FQ+ZaMtwUCowM4YNa3DjyA/zkDZNUhyRRIBEBadIKb6UpkVOwFCTFZBP4tNb83XAy86IaBdiZBmDH2swMfrC7J8j+4zuCwvrxgcQqod7yHU7FUieKptaoaQS1qZLMFYahiD26Tz0ghkA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1798883805; c=relaxed/simple;
	bh=64NbfU1C/FXtWs57leLOKzNV0p4a8bqTqnzGR/+PEP4=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=z/cvJzYdz5+anio3TbCRQyqLX4lipu2VrQFm4+gC4uGgIZLgBVPf0JfsbQy9Jb8238eRRKnZVRnUy4fSZLxZGw6MGsefnzaqoJfEkgw3BoVK6Fr0fPUBnwUMpl0syWtxGY47aB31Lmwm7kbwxJ1WBkNIQBjMKSzE7rH6Sn/nLKahlkKsEwSyfREM7N6mfUEiM0AZB3nBfRn37dtx64uWxUOXm/nIF7gD7GyYNuWNJQjaOBM1kLjgtegkb/dqUTlTMAnQpIB3JFkMEyI2xioLVrCeA1rg1oLEWc7I2dsKz+Osa4bCdljN7KYN8uJPXRnpZJk7cuu0SCsNZiZvZl5cmQ==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=miliangchuan.cn;
	s=dkim; t=1798883805;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=64NbfU1C/FXtWs57leLOKzNV0p4a8bqTqnzGR/+PEP4=;
	b=UZnNkRwtXAybnB//QvlCugZaUu1orpNrKySyJk8y9qaQQZkXXRbRXXWgLaxr7NV7JCTl/o
	qRO8wrk5I18cQvbZ94wsrrSl1fVXYmejykTr3L+tdt7Zbc/uzqt/TolpM0OtBQbwfoMsAA
	iAgXFbOeeYw8B1tybJPlY8X/gJf99pA=
Date: Sat, 2 Jan 2027 17:56:26 +0800
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH v2] thermal/drivers/mediatek/lvts: add missing fields for
 mt7987
In-Reply-To: <20260312202433.39092-1-linux@fw-web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
From: Liangchuan Mi <dev@miliangchuan.cn>
To: Frank Wunderlich <frank-w@public-files.de>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,Daniel Lezcano
 <daniel.lezcano@kernel.org>,Zhang Rui <rui.zhang@intel.com>,Lukasz Luba
 <lukasz.luba@arm.com>,Matthias Brugger
 <matthias.bgg@gmail.com>,AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>,linux-pm@vger.kernel.org,linux-kernel@vger.kernel.org,linux-arm-kernel@lists.infradead.org,linux-mediatek@lists.infradead.org,Daniel
 Golle <daniel@makrotopia.org>,Laura Nao <laura.nao@collabora.com>
Message-ID: <179888380487.7.9184061004147008858.1909624436@miliangchuan.cn>
References: <20260312202433.39092-1-linux@fw-web.de>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1909624442
X-SimpleLogin-Want-Signing: yes

Hi Frank,

I tested the two additions from your v2 on an MT7987B router, and the
driver does not crash. I used the latest driver from the thermal tree
with your patch, built as a module and loaded on a 6.12 system, so it
was not a full new kernel.

I also found that gt_calib_bit_offset should be 24 instead of 32. I sent
a separate patch on top of yours and Cc'd you:
https://lore.kernel.org/r/20270102-mt7987-golden-temp-v1-1-3ccb35602a3b@miliangchuan.cn

Thanks,
Liangchuan


