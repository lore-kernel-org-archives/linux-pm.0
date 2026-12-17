Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797519556;
	b=sVcE7QJgjgwE6izEfeG/Pz3+aHaKLDNs9eKh3NMx3MPAXHGepZt0DGT3M4k+96rn5h1w
	 btAnR8zv3jC+G/aeK53P1yZcZxOpMytvFO3JuV1IQGAyXTDzyPNbZXSZUVnZJaIbc/d3R
	 a1yDptOUpgWW9DG6JQ+UN6qNmMLSilHPnUIfMVsT/0zdoZ9+3kvEO6ZUUCjZ3FG11w6Yj
	 WPPYaLVWWTZO2VDBlGnrrWp+Wf/8jkSVpZiuQrhasuTN70pSDjMKCag6U3ySi1yr5Vwtl
	 F9467UJZ2PRO+Hqe6jB1mmT98Ezbs6M8csAmk80WKfzzEoVcZDsINccmXX2/p/6CegQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
	b=fxofy1jQuzRmFDDV9L/giJIWaWo5UEK4Qb61rmmNP2RNqMzVSJezbxaqen8eFW5soqxr
	 TUqdB+DPSTKDvJdx/0aN8mxHb7HvgRivCK9JYu+qRUd1qOLH+jYcQnExHprWRHLC0DbwC
	 tZR9Osp4jugWx9MFzQPsskTa3RqWiL7G1H95c+2qq82fy+OyFJ8+em2fWObX7OgDyWmW3
	 c9+AHZRqUm8wmgPQB2T7iTw6s890U5sBMpiTLaHC9B5Ccpxq1T25+m+W0bQgWqRHlGsc5
	 rhSj/7hHvCLVZdZsAFVE4bpEDTLmQIlslVTPN/GuSv0Ldo8NQrq7Cv97R7yNgAr551w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMdXAXm4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68082606A329
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 14:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68082606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMdXAXm4
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c3a7a72f4fso592994e87.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 06:59:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519555; cv=none;
        d=google.com; s=arc-20260327;
        b=O/mKUKBmC29ZwpQpRdB3zIqxR0AjCDn6wVYM06rrx0AeEGxnEWMhwyRCgnNhyAH7h5
         xxXfLBtX1CdiKcqdk9v71FFFFY9ONAIA3KcRZf9Bapps/8S5KPBWrmY0GzTxfeAkMlcw
         Ais0JFTGJ2ySx7vlUShn3SI6vlmX+k/+DuK6zGYi6TQFvg0QfotD2E3h2jwIERbKHOtd
         POmo5yNjzpaaRtPqYbEjeLU2UDoTWa9tFAP6LMld59SGQSyU81OoOiFhAESShOoCcsFa
         ye90uVQWUbBIc6LvcVty0Dir1SWHG4PDkMi0MmvRDp3pWFw7589PZsLUpQMF6IyYMmNV
         0qwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        fh=JQCEN+Cmb03OTavE0wl495Kk5xz/Hx6fZDW9m+iNINE=;
        b=nutH/h987eLpcLLrMePJqOPOvubeVg4uXBUX05DGqAMGl8H9Qgm11b1sC4SgexPl1K
         qpY43Z4vBhlSUaghNRzpD9JJlMUIgYPpO62Px+5rWj92lwGpfSMpM03U8n8sId0FuzsC
         3jTjIkikIV2d6bD4ZJcslHdkluQmT9tIkkPPMqbd9JcnSLtNdhs0spyoMn/8zS+9WraG
         S83QoTslIuTQMaWHYJjO3BX4shHwv32tK/yzi0XJx7bqdcK+ndUA5zrr5TVwQahjYivS
         jWsvtr0M9JwpgJlnCXt3BP3yoKX3/bF/q8jpCrLz1Rtyshiy5GCJYCqaKZd7j7XpzK2+
         hVEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519555; x=1798124355; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        b=bMdXAXm4VvrhLxI1NuX37t08/M4rVc7u2MPCIHkzt0pg/tkiVzHjAb64fpYpk+geAF
         FKkf9/enzbcSet9ZC/IjM63CQD0Mg+OvKJI+CX7CchvMUOfOYJkuce9lVqjwOhP0NA+L
         GLzYL/Jn1E75Iinoth7IjppjMzxUIU6d7rIoZ+c2fqFaVOtwLVoCwv8Y4t2vS2H9kP9T
         rTxszLSElFk5f67OWxrDVr0YdQ1RvVZ27VPcR2al0a7WNz/jXTm72pHxB3Xjg8aIH2MM
         uu2qCRwwZySdsv/nHfcptkyiI+rNIKOWFRYWl6QUiM0w34scY8upIKdNWjOTdUFNMt+/
         0Ddw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519555; x=1798124355;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Kk2mZ1dWHaTcigv4CZEZJa0wjXb3rTsmFZMDb34z54=;
        b=DAQNvLv3J3JaxaS996TRxLNDYgWssLY2YAX9EiB372r6XLPyExe3dHL97jQ259PqYS
         WML8D/URTI+ABBpHwqABTwhpiFvmdGB9v/UCMgCODocg5ZX5DiGHlfVbV1Je/fbQcZBJ
         XhekJ/AO02Xl4g3iMgNH+mTNJUGHqTy8t4iEwfAZ71gGCJgMxq5nZkstz3+mPUz8kOR8
         FKipuOQVnPmQzn8RkNty3qvwJbDz6xQzlrAQNEbCzWwiDyVDNiUYXnnrTz4Ja7oj69Tx
         mM3F4Ny/xOrNq2UwyZyx17EaSlbD1lQEt3RvXnmgC1Exr+KxEBwHLSt1cuWw85DLfEGY
         2KyQ==
X-Forwarded-Encrypted: i=1; AL+hErEV5gY9ZrTHxK7IloWgdU8wfPHu3fXdQ8S0ZJRQ2fYWIdgfGkm/HO0nZxw+DU79QCkJ29JDQSUg5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsWaFuMofI8nnBWgCIW6DkJAoY10FFn+KDhzT8QVBCnaLSyK7B
	cSOtQJ37OjBSQuWbkoRxKV7+EbUyqo93Iouu/9a9DNp9En9Q+86/HnS7bKrP3fUHwQay7Nen1GF
	/aGk92mT/HF6jgHZcXIWNRQIxnsNDOLo=
X-Gm-Gg: AZFdTZfwIK3QT8M03msLBbcVxQe9taEh5f49lNVWgk2JeqSn23iiRjcFXw1gxEHBXSO
	5zjHJu89lOg/S+Um3V7Y9lu/tyjdrmLOKJGgL8SYmaoIslv+2iNw5FXiOM6+k+mSOWHiIkgAXQN
	PzDBjy2h4Q4/MLgp2WWUmLe0IASEOcbI6g/H4Sc0eUsD60RAy280wR5//QzI0jhYGQMnJwPZNBh
	h3SfqCn6PHfJEqBKR9nm3/UxXr42V1aBpBTvCuClL8/vc5fHbWYVx5VfRNnzg307aG8vuatUcGa
	wPZvrARcyEM20/xb0GndWAdW+lvE67lYoDzTqTDFqG+Air6tD1IafgFaOYROb0mBbi4Aw6h3sMe
	CJzHm/6Zg79QSNIs2uW0Nn4vxflIMnpUyuGds6iA1Dgm3qup+jUODkwmj5iC73wj+A+y0uS+STg
	ACZLJIWobyRLh0cmLmt3U=
X-Received: by 2002:a05:6512:3b8c:b0:5c5:5c16:db81 with SMTP id
 2adb3069b0e04-5c55c16dce2mr642343e87.25.1797519553359; Thu, 17 Dec 2026
 06:59:13 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215141210.617139-1-jerrysteve1101@gmail.com>
 <20261215141210.617139-6-jerrysteve1101@gmail.com> <20261215161023.2055073-3-weihong.guan@gmail.com>
 <4ee1cd44-2ecf-4ebf-ba65-61ecfc3f5d0c@sirena.org.uk> <20261215170405.2073856-1-weihong.guan@gmail.com>
 <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
In-Reply-To: <CADOC9A-rHXKKRtWV+it_4CRqdZRXH2eEPypOo6B439EmGZDzgg@mail.gmail.com>
From: Jun Yan <jerrysteve1101@gmail.com>
Date: Thu, 17 Dec 2026 22:59:01 +0800
X-Gm-Features: Aa3M54r5B1TC0va30cW_I7RajS-m0biTiST_q-TAYQD8XnnguKXQ-MlHS1PpCwI
Message-ID: <CADOC9A9F=Z51BAxYj3PqHV_6X=O_nN8xj_xKFqpww3dz-h1v1Q@mail.gmail.com>
Subject: Re: [PATCH v3 5/8] regulator: bq257xx: Add SC8886/SC8886S OTG voltage
 range support
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	Sebastian Reichel <sre@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, mfd@lists.linux.dev, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Weihong,

> > On Tue, Dec 15, 2026 at 10:12:06PM +0800, Jun Yan wrote:
> > > +     if (option3 & SC8886_OTG_RANGE_LOW)
> > > +             return field * SC8886_OTG_VOLT_STEP_UV;
> > > +
> > > +     return SC8886_OTG_VOLT_OFFSET_UV +
> > > +            field * SC8886_OTG_VOLT_STEP_UV;
> >
> > Hi Jun,
> >
> > On the SC8886 here (RK3588 laptop, 7.4-rc6, no regulators node, OTG
> > never used), with nothing in Linux writing the OTG registers, OTG_VOLT
> > (0x06) is 0x0000 and ChargeOption3 (0x34) is 0x0030. The range bit is
> > clear, so this returns SC8886_OTG_VOLT_OFFSET_UV + 0 steps, and
> > microvolts reads 1.28 V (1280000).
> >
> > That is below both SC8886 ranges (minimums 3.00 V low, 4.28 V high).
> > With "ti,bq25703a" the same register reads as 4.48 V, the bq25703a
> > minimum. What does the datasheet say the output is for OTG_VOLT values
> > below the selected range's minimum? If it clamps, the getter could
> > report that; if not, probe may want to program a valid value. I haven't
> > enabled OTG to measure it. Here it only shows in sysfs: no consumer, no
> > constraints.
> >
>
> You're correct. The SC8886 datasheet states:
>
>     OTG voltage ranges from 3000mV to 20800mV, with 8mV resolution.
>     Any OTG voltage command which is not among 3000mV to 20800mV
>     is ignored.
>
> When the range bit is clear and OTG_VOLT (0x06) is 0x0000,
> we should return 0V in this case.
>

Sorry, my previous reply was wrong.

The register holds an out-of-range DAC command that the hardware ignores,
so the voltage has not been set yet.
include/linux/regulator/driver.h documents .get_voltage as:
    return -ENOTRECOVERABLE if regulator can't be read at bootup and
    hasn't been set yet.

That matches this case, so returning -ENOTRECOVERABLE is more appropriate.
Regulator core then programs a valid voltage from the DT constraints
during probe.

Thanks for testing and catching this.

Regards,
Jun
