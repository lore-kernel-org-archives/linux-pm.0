Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280408;
	b=2G9Nc2shyFmm67irlzgDw0vm62NSZxDErxusWuXcr5qtcw2J5NL7A5fRmeiENGRh+vKc
	 iJFcmuN6ivkhcNyU/CZZrI/WaKE03TIGyHrsxAZY0ZizXa1c0JrYKthL8zQ9/+XpCCSpn
	 QT6041GNzcgOJpjG9wBOixf07Wf9hWysdFM1IIAtE2etjMeZPYu9o8liSB6lW//CxQkz1
	 ikzOGdjtShibONg+qFnOlELMAA73lIRs/O3PBdcTLyxSSBZKYWvRYCQ8RvGBDkFvjwQrl
	 q58HELe2kpBTpB+QVMBFIiZ/3YBYqlepTJWg0lHpOrGhsKrnDzl+njNDlI6Ih7z/f8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
	b=EX1j6ZQOew2jSQ8FaPoktBkbTmgD/ry5uLOuRk6YHsGNNovjdLhqa7L8vqLxJUcPuS0l
	 5MpH9IQjL8RlNEGqqVintktyf8mjUThXupMObdyz879mLBDt8bafG1IHK+FqFs8SUEk89
	 ehVVWX0o2ONMG1zyZGoCKao4+XP5y0yobYjV4ISMHlkaav6pBd3KagpVHhjapluvnltON
	 n9um7V6llf01Hto5SWp7G+TtJ3bpODvOZ4hKhfQ+osCP0VNtbNop07wWprzLEiXSkSBtb
	 uh4fQgKUgpi5VRXbU5dkW5fvxJN+YWfvKhDs8zQoHNapEnMwg8C1UQyF7cD8B+t1pzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B04606A329
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 20:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B04606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4885f8f.1
        for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280406; x=1797885206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=Jf1if79gYhwFK3P0BBubo2pP6Xfych3iF8PW9hq4mRfym1SLeUQQFU83fmBa46GHUZ
         yCNiCfhgldQwJzZ53pJf/Tbo8TxNFITBD/z7uUGFi6rVhF+3FunzlK3OMZsRxDCoM1Yc
         zdipr9JyQvJNXzQ1VTFP8OHbJ6Q0ID6pm3FFZB9Sit3mW88SMaT/8em/IGif3F2axflx
         6hSG24ay946Xf7LVIRIcfyM4y8tJXLo/rwizUqP7wKumQhy7SrpWKsbE3ha8gIrotmDe
         BCIDw0E6oqn1/ud7FlpktDxc1eN9uuR9gUp1+DTk3eG8InKAfQef/QHfUWy5vetgPp6P
         0rIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280406; x=1797885206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=TL/OPNKZ/5GGwvOxZxgV2ofctsCPDBXdvOwQgZmydfTFS3dhx5WozSFo/2QBFztQxQ
         WdnRf51Id7lghtu6ciPUdgJhh8nXRXZE9wUIyPl3fD+3nxkf4ayzLvqpx3fnV/IQA8mK
         1Eu+q+AjGJc4mL+JnItRLgK+YKbiR6025Ofhmz1TmAN55/KrF63TBdy0RIYvDiOEZ4eb
         9SOYTM4B+U0YvsF0X8Jsku1oaNaEb77oXzPzgTdwV2bws5EY3I4kMis/Sa677kkGrmFn
         9dN7ONU4Kz0G0kUDaGjAFG5XmzJcz5Z2IWjfv2UNmH14d43cudEUFlYa8+MLEhIVuv3p
         C6dA==
X-Forwarded-Encrypted: i=1; AL+hErFwLqZsJFlE1PhJ1+02Uy0VWoPqSV6ydYkXJ0tIP417QpBf3Ed/4Pe9WBDQEcK5ufUC+0EnlA5m9g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtjFlfzx6thJI1MM5bOP72z+YKMZXaprcMkcTKYjOFPCPYoAKb
	7Rwx4wiOMCzL8Yvg/ImJTvBOk0yHK/HbYcrPR/pfghOxicwNeI6JPscrlMN5m9NFim4=
X-Gm-Gg: AZFdTZfGU9i7R8zlTEIIUEFaka4rkvX6TDHLR1hssAc+39qqWs3rJjRJsZYj94C2imq
	ZrmDUDuqcnUrgdh8ZuTI06RWqcC19mjRHevxxQzcPCxXNkjBK1sjiYKIMm4s+2tzVmSjigoSCFZ
	+V4d9BfssDqBNS0vKLPzjEmtK4bdfZvyPpfFivJIcIvU33FEz6kGb+RrqddLfBfTS0CvmtmU/XR
	RXmQsYA/P0pfPd0l2ajAx1Dqb/ThmsliQMBULIyRNGeNjzlDW8oHgWITaIrrspPaDTKrHfhhgsX
	Q9O4brCezdUH+Rg99kVHyg0j1o0KfYhs3Mke9NTHPVrJ7Etc7urOlPDETjDixfAnmr/fVvBF0G5
	cHbiD5Id1NsVzp1x8QjTxI9JSNHoO5wBJctHr/Jzj+t+rZUMuvtpIdTvU0dpccxa77UZP4vBFor
	IUAKlKGFlO2/xhM0vIjacROOBJT/Xk1926kJ4I4qIRf6r9W88h4NTcAtax/ttx8m+piqwd8F0+u
	uklqHEE0LqPcdH/BGpXc3bgmHs9zDwkh+dii1N1X6VmApHFcnYncHruynNHa/SYQszz9JfPbyUJ
	bBpKTbGq6qMg4NzQnwGKHx6VEHXWOmRnMZT8lJusceO4i7Jgad047jM=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e4e62ee3d3mr14340965f8f.49.1797280405993;
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90478808esm235895f8f.45.2026.12.14.12.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Date: Mon, 14 Dec 2026 21:33:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Message-ID: <ayBSESG6r7Yk4n3y@monoceros>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="vvgclze7rhwsdya7"
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>


--vvgclze7rhwsdya7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 10:20:56PM +0530, Venkat Yadlapati via B4 Relay wrote:
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>

Please don't' include <linux/mod_devicetable.h>. of_device_id is already
defined via <linux/i2c.h> and <linux/mod_devicetable.h> pulls in several
more *_device_id that you don't use and that thus create unneeded build
dependencies.

Same for patch 6 (with <linux/platform_device.h> instead of <linux/i2c.h>).

Best regards
Uwe

--vvgclze7rhwsdya7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUpAACgkQj4D7WH0S
/k7/mAf/UmEYa9vNIk8qJ8D7gnmxxO8CA+7bIfXVMtqcbCtwZRp5LFYTRNtv52yr
UL54y7aDeU66D0r1TbHDLNUQiQGIVaNI/njCqH1/zQLAWbwfATFHGZp4khl/773C
Xtd/S0zsiua/EdeqA8b2fb1gxF+kfa3hM3W84l/zFIsbS7p6nG/4nHizZVT92PuP
ZnaJkMxnjaYBZhsgdnKbpeO/2VVa5AVjSHvEZWHsAhntejD8Z5yIgS8e5NnW/7rD
FdYBFpMMFXrIl1igena+/2Fw88dTMVrt1weYsIpAQhw/awpNeFdzYEuiUdZ/Xydh
CBxLI8lOh4bVo7rs13swO6iVZXme/g==
=UJ5+
-----END PGP SIGNATURE-----

--vvgclze7rhwsdya7--
