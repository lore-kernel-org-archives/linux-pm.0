Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171721;
	b=tdFSczRPbNqpygkawm/K0P+x1mJwmfz+yjglIWsOCEvJijzOLrywNhVW3eOdc9vhlRbB
	 buItwh5Qe1Idoqafmaz/6CmbszzG+JVNHG7Hoe5V4JbMyuHV8rNPa17glRT+oXKW3QILZ
	 fFW3F9Ig+vaXprmEoP3n+VPkDdamCCms0aOIDQJPUEtqs98pbrzBuxTeC7RFun99X/jZT
	 bBvL1W934I41oFi8kCZ45XkkiXT3DnncMz0qQaa+p76phgXIz+Rzf7P0spAjXkuppiRXU
	 D8vqRO6MnkFaum0b2Dy0chKoW5KVp9SCg3m2IyEHxgXuPzX6vReOxIT6u6CB6cyusFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171721;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=9fL5Qn8ZY/xjBabeiFKx8dCAXj1YC4Wc0v1bi72hiNU=;
	b=NFNYy/kDQ1R8nWBE2VCt+c+fy9bTFZT63qKdeEPdQcLfSoyYzgFawSgmPAOx9gLa5JC0
	 6rcZmDhAiFbGMr69q6LPBT5bEBuCZFmdWwW3mf9SyIsDEhNnOXC7ja/E8Ah5yW4y5sXRQ
	 zgrTIF9Wi8kAdZ6bEU4zRdFeARGGlLJ+Cyds3p9pCa9+zjQv0J8l1DnY2rK2lMUkZmcmB
	 g+2r2P1mTsx9NawEN6/hyL57CPzoxfsi5Q6M7HCHoevQ2ONHDdoviwyYDm5J75gOaIXAn
	 nI0D4qyQ9nmVlhFGwiYEQbw5MVUYQ40a1iD+TXRenErMZPTpWOmJSkMhyvgmXO0hDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FOxTQub5;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7F0606A327;
	Sun, 13 Dec 2026 14:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7F0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FOxTQub5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797171720; x=1828707720;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=tIJsm/8Yro7Zdhya2w/I8Liv8MJJXCEWj2Lz172Gh6k=;
  b=FOxTQub5WLQwmtDn3Wwc8kSbR8KHcPzBt9X6MonJV9EKyMBfTY+cxw95
   b69XwcTRTbwA48SIpGcS5aQGYUXVORBHB42esDRZ2ScQ0lziRWwXrjcv1
   31f7eGxTyWHsXGdrLNH1KRVeEK1y+3eK6HMkM+IptRIuNRwe6hT3po79J
   5tB5+hqxD1CT2xLTFYPC4Suoe60lhFK82iGQxNjHCEYxg8RvrDONPgQ2Q
   WqMLwHO8GqGgLJ8Y+MFryNYJ9Ij8DkoYjjiMDZDjQo2M9bv7HoO0ZGXE8
   dsIlSAGdd9tXhkFxR0+PkEwUWKD7NItN2xdqNEMKy1+yyaKELy6/3DW1A
   g==;
X-CSE-ConnectionGUID: IryW9AteQrOvomBr8xsfcw==
X-CSE-MsgGUID: Zct6Eb94RESDJfanPIXmlg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="119164"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="119164"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:22:00 -0800
X-CSE-ConnectionGUID: QXGsINiAQeSk5S5X6eu3Eg==
X-CSE-MsgGUID: aqLIzN3DQwqqdHGIauv77Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16970514"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:21:55 -0800
Date: Sun, 13 Dec 2026 16:21:52 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org,
	mfd@lists.linux.dev, linux-iio@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 06/11] iio: adc: Add MediaTek MT6375 ADC
Message-ID: <ax6qALX3TuNvfTcT@ashevche-desk.local>
References: <20261213-aries-mt6375-v1-0-ec9d2d66f980@yahoo.com>
 <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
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
In-Reply-To: <20261213-aries-mt6375-v1-6-ec9d2d66f980@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 02:04:29PM +0530, Venkat Yadlapati via B4 Relay wrote:

...


> +	ret = regmap_read_poll_timeout(adc->regmap, MT6375_REG_ADC_CFG3, regval,
> +				       !(regval & MT6375_ONESHOT_MASK),
> +				       MT6375_ADC_POLL_US, MT6375_ADC_TIMEOUT_US);

> +	if (ret && ret != -ETIMEDOUT)
> +		return ret;

One more thing, what is this?

-- 
With Best Regards,
Andy Shevchenko


