Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798451047;
	b=Dl7ypo4NYdxCzGjlZUCUzXy78WYsnPnPp2PjcHDUKUYYKIAQxrauIjSJgCUP6V8o+TBo
	 hpuRpAgAjth4NLLNJPfWFqhLanpzcX20tK6WdtBRB7VnGw7zb7bnKbXpXBn32pJte56pF
	 8WkxJzRKOVvcF5FxvUSLD9BkP7AD6iJOmdHt/1eyKW1czCDP28FyFwSl5hbgQ8wHhJ0Sl
	 D0r8nzOZPup0w24p4Hjx4g/hypsWES9FybH4qTv+iqslroWqREBav5rd1XrpMQwoX4VlX
	 wreys4+IqHFG0y21D2wQAX9ePbMkRnxj0wiR1JDrLOE84SZRoQ3c7rGdb+Opjrmif7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798451047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
	b=uxqIVYdrSUlw7xuu32AhQ1n+5IbpOa2slmPrvxyCd8NxdVAImgGfzQGCa0E+DaQSKkv+
	 0wvOl0NU331p6CLUuf6U/T6fCEfwTTM1pq7HtB99h+KFBYTPXYujxlLe3J2Fe+ibD9uYb
	 64Nju6sBiVhY5pQU9WRghDQZvQCTp79qU3TO6Apf7Kp3WHaDJqqONWkzaNqtDnKVR7ixN
	 UFgxG54dQFOfKYueThyvKS2QBI2fM9nasZcNBblwFgIQMemJo+qkG+xlhvTjNtZcOqlkS
	 zF44ZUL1Rtr29sjGDEAHhkIHs59bR9B7lKYv9LpqfQE7LogFT1QKV3ygSMcqj1gu2+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rqk3shHk;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A300606A682
	for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 09:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A300606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Rqk3shHk
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so4356045e9.1
        for <linux-pm@vger.kernel.org>; Mon, 28 Dec 2026 01:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798451045; x=1799055845; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
        b=Rqk3shHkkfducgqO3OuthjGcnzYUSaFLffqdPGgdXYQ/3pI2LztcfR4cU2Ax5jXVCQ
         xJlIH/wr5E2La52DxTZ2K28btALzkr+6aIj6914yk+C+TLLntVfUvgtbHmmDzZxHQADt
         gWg1OxEztA99XzRRjeubN6iBohz3HyxTK/PM2uVLEX5sETKjDI1LRhLnMRXP2jkF1ATQ
         YjcuQJAzBI1KOWdXZgxABCi/+ChRZ0nAEJWbI4adZIuWtZS9EbccycvkKyfCKKvOj52b
         JT/QUSXCafskDhowbG478h34EAbo7djrYQ8fWvj1oh956MPlCIhXjXX5yznfhpKJyGGB
         0h1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451045; x=1799055845;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uv/5kxb8CV+T+rIEixGtMogwOcdMvC8G3D5TUT8v89A=;
        b=JSrcwaRVmEoFk1O/sOmFlBRsxwCNtcr7SurDiNtJ/7tAE/r9oxQW01MdzdHtKpWJts
         qJOk9gFr3DgBHzRX+rm/EIIuarlK78akVP6ajCB8omlg+1oZbAKgJHiwNo3h/t1+0o8K
         S9kyK/HVXRpyHxqL2xR7H4TJp5U/H74mN7W14yDuJdz1Kxe64qycBVlW2visGqXv9nXR
         EPzXCKOANjzAUG6gFOmXH6UWKa3w+l6khU//1WGbmWyc/Cd8nF52/yhkcQiWJSbFRmkz
         YnwNVH9pDTYmGN6dFGt7+bXdH8SMwGAJVhgo6gDDILfL0lI9Jmwp824RZf8qicW7fTHk
         HZ8Q==
X-Forwarded-Encrypted: i=1; AL+hErHWthJepHJR1hAw0kbucEEo7z/EIiguPg/1Y+I+euCNAxh8pPjixtn2k/UFVQhBZKsUt4hAhHj5mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFy7V7pXV2JYkXsgQ3bMHRc3RS4/aN7GPdo6MFK8Cl7BTLC3hwB
	o9uuYNrvbxpmyh7srDxRxbPtQsXB4BJds60G/h/MFk3m4Sh1l2FftRtOYSls3DMu3bA=
X-Gm-Gg: AZFdTZdKaBkplYvI3oFB1pgBfFkBdNRAYNqjUDpUTs4Bmo5gooFdGR8s+7goDG+XyZQ
	5mcHhrs7gvDiLVfmlE4e2YBbyj75RQSxelNovc9IA6YpjJ9x4hoUI5TOQK+4IUdo8F1PFBtjctq
	kIRLUOEY/6S9tNW235dNGhNcX7mal6u68XEZG8ydt/fpXdxDEjV5H0cVIGlR0x1c/zLrkR4UKL/
	F+hccxpxNvuaRnt3S0DsY+uvw7QgYYt8Y39tn04BOD6Cfzcwiz7j+9W91M6T2GfGplKIKehN01Z
	+uVYrPfiFjpG5fDLONREcMZ9ys8/SWlRW3Yb01h/BCS91znEDt8APDjQSIpdl7P9InZSaJINgjs
	Ww93KJVa9yYM52hJSRBs2n8Nh0oBsyYe4lHuiJGR16tMfSWr/gCclkmFRDoxrtyrhl9lr5o3Weh
	/wICONMoC89Pwy/tTDmE1XntSXrx2CnpYPVuJ1ICAkD8w2Zm2mmMgndamogywaPhL9Sxi//tfZ9
	DBkAXNlT3LT6vuycIzfcHJdkgwcOwMq7v4s1yMh7oHOkGvlHNTaQDJqGWo/RLEsi0GFBAbPzAct
	hSA59+lU3xh7ow1X71YimtlT+yuyqwdSuAMLa18QHhEa9XAw4obiyH1gAh/UmnDz8MJbhUInbZy
	2Zg==
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr311274375e9.18.1798451044606;
        Mon, 28 Dec 2026 01:44:04 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm540522925e9.1.2026.12.28.01.44.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:44:03 -0800 (PST)
Date: Mon, 28 Dec 2026 10:44:02 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Adrian Nguyen <thenguyen1024@gmail.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Casey Connolly <casey.connolly@linaro.org>
Subject: Re: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger driver
Message-ID: <azIud9Ccb2UKJh0f@monoceros>
References: <20261226123826.63923-1-thenguyen1024@gmail.com>
 <20261226123826.63923-3-thenguyen1024@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="p5mlxbs4z4f2fktr"
Content-Disposition: inline
In-Reply-To: <20261226123826.63923-3-thenguyen1024@gmail.com>


--p5mlxbs4z4f2fktr
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v4 2/2] power: supply: Add Qualcomm SMB1351 charger driver
MIME-Version: 1.0

Hello,

On Sat, Dec 26, 2026 at 07:38:26PM +0700, Adrian Nguyen wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. All the *_device_id
you're using here are already provided by <linux/i2c.h> with less build
dependencies.

Thanks
Uwe

--p5mlxbs4z4f2fktr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyL18ACgkQj4D7WH0S
/k6t1AgApeGGLBffEC6zLJrKbx1lp1kRZpFpS0PW2JIksMu8/Zi6MU6VDGMm0dnE
wV9nJPFoYmy7kGcJ+oWwV8vTlLS9f0VtvvhBcPqeqWMBIe8X7p0pkdYjYVsREsEY
GVjk/aN5YdAlfgftJgDAkUPCOwdMHj3BZsIrYaSZfDY8/5p3HArjj7y/faGsdX5K
xpl/t+Vv+hMFw8rDJviqHH5mbRrbcD+IWHDE9Ql4h+By3D8TacrAazyMdXJVoe//
2g1ihx5tyUsxqN7ruAkfu921N6cmamsmmPGGMCGphcwi2Z6sA1LO2KGwH6kereoV
9B36JhhiUzMI630mDes8ZuoObO73pA==
=72Vl
-----END PGP SIGNATURE-----

--p5mlxbs4z4f2fktr--
