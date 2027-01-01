Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798785508;
	b=NbyoxfWlXpaEPMz+yHeYni1sl3HfV1rHzZ0DckBVTe9n+IwHJauBOlqXoP+clIulfqCV
	 bjvyRwHSQ62jQDT08j4CRdVMTSifwSEDdDW4P79RTCwejqcmOPtcoyAC6R8Px4QLfnZHH
	 T+Q23KUgnsknC9BTrYHNQWDR5P1CtZa13GOmfcamddIBHZ2gp6GusOjB3QyrFGJJ11Yvp
	 Ln2mUug3LY1mI8qYCWcOgQPxYAHPKI9Ec0kFazXSXvr35O/YwY6v3yDzZhaBP6jJsseeJ
	 Tx9tvCrURnWpUxS5mMbr1RTPRaSyh5XxN27/g4uZqfVzJC48/424ojLnvO+ynF//v8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798785508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b9Kx+lKvKFcBy/rAEyhbDv9WcZzvZntg0lyiAgW0HxI=;
	b=dRmG00okShIpQ8JdNhpH0J1/PTk3FUTbFAslL0S+ahW+V7YPZKP4LNHpgE7i4nvYl3QI
	 jPCaGRTNPV+pm+/xXnSMf3uCm2+a8+YqFqu5ydkRrGLOl9tw/K1N0RU0Zh3Dk914PKcXJ
	 CKTy/HC+r5Q3tY8Wse6mwpPQIX4X++hv43tXNkPA0ym3r1uLf8A3IzQDZK0g36A/Id2In
	 TbWPF6uq1rfcEugiAZJR4vGXuL1c6d4nDg1JNLZZ1asFKqpNhALnTh838IpqxYcjAyKql
	 BtcrYjLfjVb9csgjp84yfRc1c1AfF7NDJhX5Llmm0FY0NcyKk3s3zLLSjPbE7rivE2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBHhSk+2;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9AA606A685
	for <linux-pm@vger.kernel.org>; Fri,  1 Jan 2027 06:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9AA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBHhSk+2
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so17807794eec.1
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 22:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798785507; x=1799390307; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b9Kx+lKvKFcBy/rAEyhbDv9WcZzvZntg0lyiAgW0HxI=;
        b=SBHhSk+2hn4HutIfhlmU9KSxeacbxaq8LWXH+GieIEh2celrsJUmQtcITy538qJ3IC
         KGrwogu2mEYfGhyhXArzEgGkkQ/clwMp8kdtFHKDy2mQNgQEfGHQno7jC/mJJg5s80iv
         oFCTq4giUwnNCt5FtFohGIy8BU37WI/yw5hT/XEY68ohWcSra78FcboVz3hGu8/aWF9n
         xf7xMFYwRah7AoV2GeGgRTpNg76gpd078nZXdV7vC/TxU7A60+I7gUWbfelod+6jWQZR
         2mNKjphHwB0UWjAedHakfPbpKD/yXS+ytzgsnx+ubDxZl5g3Uxf5pWzhU5U8iWNEzsQ4
         pPGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798785507; x=1799390307;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9Kx+lKvKFcBy/rAEyhbDv9WcZzvZntg0lyiAgW0HxI=;
        b=M0U6SD2Z4fqXdBcLz9WyPWOAy00lJrPqD7w1dWenXJBQe20igQz5zG8iGD+wTV3m4Y
         X+y5UYY+3jFop0gjJkaS1h8Q8vGEUELjLius7fF975YgOz3N6rl/1X+yyMqWLlbeKWgK
         8WFD0MpKXQorYoYdtclyHVgxc4/hubBVTVRjEiiXT1Mlm+93H+B1ug85wju0StWQr+T4
         ySEldVxUdU6wCsXfxXROig8k42Il5d6X24coo0KXOp6nEuu+X5o4AWexxWkKbwaJHO+L
         AX/IOzepd7uhYZx3EM7zDWlGciX6y+R5bjVQl95JM+TLaGLtv4MDydRNLAkSj/CqtNHZ
         a5OA==
X-Forwarded-Encrypted: i=1; AL+hErHth4+WJgm+t85NNe1Attxuca3SpTTSnqxufkaJ3/nj5ApKFaE2VTdGFExx5ap6F4yM2lHx5aDpxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmt5lROBviuWt3lXTZ/NHxAIBreevJLfLv8zD6wqJOA8eL4As+
	zTPBOATlajl0chT8TVzUaPRXqkhHVGw3ppEIAdC8BoItzy+jTjaxdGpk
X-Gm-Gg: AZFdTZeHTdZH4ROBYYh8CBHcdZt8uKUgqaUz2q1kl3Swd1GYv8Cr6WWDQ39GRlytgqG
	Dfx82nrmKlhCDtmxOihEjACxCkXd2aqXB7EHfpDyya7RW17Dw0f739x4uwn5B0XZp4EOSsv8t6t
	q85HuPrWbNQXpe55KOWSPVPyLLk0qSC7HbyTQ1rK02dZ5c5Odw2jQukQOPJk8Yg6NUWgLK+jiQY
	CnU30vrR7r6iHKXIVF0peCoJmbGeu9UXyBuJe/YCoT3/H99iNBWTmGu4GSVI6tds8c4o4zlAbQI
	eMQdOUUTsCxEWh9p2X6HvGW7LD3Sgc/5Fq63aOavxzMCsPEiHOMz4WJf4ZGsjiDISdRz2519RtP
	ILn8rd/fKLG/qLHmx5NQiTPFsurjwXd6807InlQ8gVf/sRlKAKMADDtqVpgrCdmAQuk9UsfWQ7j
	bKTtA8cbGnAC9Icy4IEKcquyqqpKjKvofkDn6ENeyjWWWUNOYWr+AXAfI5BANhJnkJU8ObNsSOk
	tDZmjV3oLBRyKu3cOgoRVEUqfixR9f1Ft9vKmMATgsEHxxInF4SBkEezeaItsBYF5nhNiYiYXMJ
	m4SOfRbaiI1Vc4HZF4EpGiCKmW6NMunnT73qsSYW0oR0Mu+MReUVdkiMTS2RweOmT7HUalM4oso
	N6CNo6w4LIsdiT54qSw==
X-Received: by 2002:a05:7300:dc05:b0:38a:b4f3:1e48 with SMTP id 5a478bee46e88-38b181ea948mr43992022eec.2.1798785506597;
        Thu, 31 Dec 2026 22:38:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1b41:9285:a955:108a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm118895676c88.0.2026.12.31.22.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:38:26 -0800 (PST)
Date: Thu, 31 Dec 2026 22:38:23 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: mikhail.nezhinsky@gmail.com
Cc: Guenter Roeck <linux@roeck-us.net>, Sebastian Reichel <sre@kernel.org>, 
	Linus Walleij <linusw@kernel.org>, Emil Dahl Juhl <juhl.emildahl@gmail.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, linux-hwmon@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 2/2] hwmon: (ntc_thermistor) Fix the ncpXXwm474 sensor
 table
Message-ID: <azdJcG5bgjuMaeSN@google.com>
References: <20270101-ntc-wm474-v1-0-fee10c8b1ae1@gmail.com>
 <20270101-ntc-wm474-v1-2-fee10c8b1ae1@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270101-ntc-wm474-v1-2-fee10c8b1ae1@gmail.com>

Hi Mikhail,

On Fri, Jan 01, 2027 at 01:18:01AM +0100, Mikhail Nezhinsky via B4 Relay wrote:
> From: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
> 
> The table for the Murata NCP18WM474 was read off a graph at a few points,
> with straight lines between them. The resistance of a thermistor falls
> roughly exponentially with temperature, so most values between those
> points are too high, and the entries at -20 degrees C and below are too
> low. As a result a true -15 degrees C is reported as -12.4, 10 as 15.3
> and 35 as 38.7. The error grows to 11 degrees near -28.6, and below that
> there is no reading at all, because the first entry of the table is too
> small.
> 
> Use the nominal resistances that Murata publishes for this part. They
> give B-constants of 4500 K (25/50), 4571 K (25/80), 4582 K (25/85) and
> 4614 K (25/100), the same as on Murata's product page.
> 
> Below 5 degrees C the new entries are more than 429 kOhm apart, so this
> change needs "fixp-arith: Fix overflow in fixp_linear_interpolate()".
> 
> AI agents found the problem and prepared the table and this text.
> I have read both changes and take responsibility for them.
> Only the numbers in the table change. The temperatures above were
> computed with the driver's own functions, after the previous change.
> With the new table they are exact at the entries and within 0.3 degrees
> between them, compared with Murata's values in steps of 1 degree. The
> driver was compiled for x86_64 and 32-bit arm. Not tested on hardware.

This paragraph should go below "---".

> 
> Link: https://pim.murata.com/asset/pim4/ntcForTemperatureSensor/NTHCG204_TXT_NTCFORTEMPERATURESENSOR
> Link: https://www.murata.com/en-eu/products/productdetail?partno=NCP18WM474E03RB
> Fixes: 13e6612fd333 ("hwmon: (ntc-thermistor) Add Murata ncp18wm474")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mikhail Nezhinsky <mikhail.nezhinsky@gmail.com>
> ---
>  drivers/hwmon/ntc_thermistor.c | 66 +++++++++++++++++++++---------------------
>  1 file changed, 33 insertions(+), 33 deletions(-)
> 
> diff --git a/drivers/hwmon/ntc_thermistor.c b/drivers/hwmon/ntc_thermistor.c
> index 3ed5048..204a123 100644
> --- a/drivers/hwmon/ntc_thermistor.c
> +++ b/drivers/hwmon/ntc_thermistor.c
> @@ -220,40 +220,40 @@ static const struct ntc_compensation ncpXXxh103[] = {
>  };
>  
>  static const struct ntc_compensation ncpXXwm474[] = {
> -	{ .temp_c	= -40, .ohm	= 10900000 },
> -	{ .temp_c	= -35, .ohm	= 9600000 },
> -	{ .temp_c	= -30, .ohm	= 8300000 },
> -	{ .temp_c	= -25, .ohm	= 7000000 },
> -	{ .temp_c	= -20, .ohm	= 5980000 },
> -	{ .temp_c	= -15, .ohm	= 4960000 },
> -	{ .temp_c	= -10, .ohm	= 3940000 },
> -	{ .temp_c	= -5, .ohm	= 2920000 },
> -	{ .temp_c	= 0, .ohm	= 1900000 },
> -	{ .temp_c	= 5, .ohm	= 1614000 },
> -	{ .temp_c	= 10, .ohm	= 1328000 },
> -	{ .temp_c	= 15, .ohm	= 1042000 },
> -	{ .temp_c	= 20, .ohm	= 756000 },
> +	{ .temp_c	= -40, .ohm	= 24751661 },
> +	{ .temp_c	= -35, .ohm	= 17127169 },
> +	{ .temp_c	= -30, .ohm	= 12014762 },
> +	{ .temp_c	= -25, .ohm	= 8524305 },
> +	{ .temp_c	= -20, .ohm	= 6113811 },
> +	{ .temp_c	= -15, .ohm	= 4435437 },
> +	{ .temp_c	= -10, .ohm	= 3249216 },
> +	{ .temp_c	= -5, .ohm	= 2403515 },
> +	{ .temp_c	= 0, .ohm	= 1794358 },
> +	{ .temp_c	= 5, .ohm	= 1351294 },
> +	{ .temp_c	= 10, .ohm	= 1025870 },
> +	{ .temp_c	= 15, .ohm	= 785018 },
> +	{ .temp_c	= 20, .ohm	= 605252 },
>  	{ .temp_c	= 25, .ohm	= 470000 },
> -	{ .temp_c	= 30, .ohm	= 404000 },
> -	{ .temp_c	= 35, .ohm	= 338000 },
> -	{ .temp_c	= 40, .ohm	= 272000 },
> -	{ .temp_c	= 45, .ohm	= 206000 },
> -	{ .temp_c	= 50, .ohm	= 140000 },
> -	{ .temp_c	= 55, .ohm	= 122000 },
> -	{ .temp_c	= 60, .ohm	= 104000 },
> -	{ .temp_c	= 65, .ohm	= 86000 },
> -	{ .temp_c	= 70, .ohm	= 68000 },
> -	{ .temp_c	= 75, .ohm	= 50000 },
> -	{ .temp_c	= 80, .ohm	= 44200 },
> -	{ .temp_c	= 85, .ohm	= 38400 },
> -	{ .temp_c	= 90, .ohm	= 32600 },
> -	{ .temp_c	= 95, .ohm	= 26800 },
> -	{ .temp_c	= 100, .ohm	= 21000 },
> -	{ .temp_c	= 105, .ohm	= 18600 },
> -	{ .temp_c	= 110, .ohm	= 16200 },
> -	{ .temp_c	= 115, .ohm	= 13800 },
> -	{ .temp_c	= 120, .ohm	= 11400 },
> -	{ .temp_c	= 125, .ohm	= 9000 },
> +	{ .temp_c	= 30, .ohm	= 367480 },
> +	{ .temp_c	= 35, .ohm	= 289186 },
> +	{ .temp_c	= 40, .ohm	= 229014 },
> +	{ .temp_c	= 45, .ohm	= 182485 },
> +	{ .temp_c	= 50, .ohm	= 146215 },
> +	{ .temp_c	= 55, .ohm	= 117828 },
> +	{ .temp_c	= 60, .ohm	= 95420 },
> +	{ .temp_c	= 65, .ohm	= 77718 },
> +	{ .temp_c	= 70, .ohm	= 63584 },
> +	{ .temp_c	= 75, .ohm	= 52260 },
> +	{ .temp_c	= 80, .ohm	= 43166 },
> +	{ .temp_c	= 85, .ohm	= 35808 },
> +	{ .temp_c	= 90, .ohm	= 29828 },
> +	{ .temp_c	= 95, .ohm	= 24961 },
> +	{ .temp_c	= 100, .ohm	= 20955 },
> +	{ .temp_c	= 105, .ohm	= 17668 },
> +	{ .temp_c	= 110, .ohm	= 14951 },
> +	{ .temp_c	= 115, .ohm	= 12695 },
> +	{ .temp_c	= 120, .ohm	= 10824 },
> +	{ .temp_c	= 125, .ohm	= 9259 },
>  };
>  
>  /*
> 


Thanks.

-- 
Dmitry
