Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851913;
	b=qJ/C1wM0a+f/S/MzdwIhhfde5FISm3u3wgNFaUpG2pzD9Wpzk14R45ZwmQMYKDfky/3y
	 L2cooyBjliwPaHhTL6Bp43r7ldLNCGL5gWpWHke2yZquNfGp3fsGTjhJgUgNeMCbwaGCE
	 YR61+5L39Dyttvh7dsE3adQayI0tiMdQEUtFUiXS6GUE0x3Ry++u1JE8NOPK85MjXBB+2
	 oh0m8BF+lbJzdnbTkjxfDZjQ9RHnZ/bXf0T2EVcRO/IbOA6SHMVHShUEio/ppJPzpPKpm
	 iNSxS6poTMS1JYO5hSU3csJTPcb7+4r+mZLvHMWUCG//AfrItfKIJHBy+uBiLpIm1Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851913;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=p37yyntj87HKsJxN7ryggEQAswPWEZbNRMKkBRJ6JpU=;
	b=VkQN+7xUCaydS35SlUA5S3QRY5fMdqZmV8suwHJBlJQwbG3pRmVVmxq6RWkUb/FazjM1
	 9Uz0jcPOjgwI/9W4FaY1cPljyWbEpWeSr0Ro0nBMn5besQxjZwQVWzWm4mvOaxmQh3r+d
	 ROsOHVxIcKsKnZZgo8IQQSK0MUx1cSYsAKpHVtbe10uCefcPmNkg6/vaJ97mf2sTft1qF
	 1Zq8+Fds/vO3guso61cFoXzi9P5HqloB0UjxzXFuYPmfFcEt5fbxGK50RWJaKBxablirs
	 IvAMcF15301hkqP63RYlzwWUVmQREXlZwdpNoVPBYVQuK/qzZg31UqaZmTt7ONAMDIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dhI+LkgC;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00F1D606A332;
	Mon, 21 Dec 2026 11:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00F1D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dhI+LkgC
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 801CB150C;
	Mon, 21 Dec 2026 03:18:29 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C3A1F3F85F;
	Mon, 21 Dec 2026 03:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797851912; bh=2VKcTlflZF+6FFZnTqgaAvYa9QLtuufShovqNxsLJ/g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dhI+LkgCklMq76BMvFFB9mVTTc1rvJ8xfA8rhWtfLxD0NcGbUu3bm5sSOUHPHCVH0
	 MwaZlZUI2BV7jfcGN3RDLkyse5sEchN4btcZ90pK1dScFOE1XtRh8LDUDkFUsPFmHL
	 mTU36fzkCRZu8JCwzNYzdovzVV2T52FUbaZj0vY4=
Date: Mon, 21 Dec 2026 11:18:29 +0000
From: Leo Yan <leo.yan@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Frank Li <Frank.Li@nxp.com>, coresight@lists.linaro.org,
	regressions@lists.linux.dev,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>, James Clark <james.clark@linaro.org>,
	linux-pm@vger.kernel.org, Mike Leach <mike.leach@arm.com>,
	Christian Loehle <christian.loehle@arm.com>,
	linux-amarula@amarulasolutions.com, Peng Fan <peng.fan@nxp.com>,
	michael@amarulasolutions.com, Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Shawn Guo <shawnguo@kernel.org>, devicetree@vger.kernel.org,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2] arm64: dts: imx8mp: Set arm,primecell-periphid in the
 ETM nodes
Message-ID: <20261221111829.GP7232@e132581.arm.com>
References: <20261219075052.3490810-1-dario.binacchi@amarulasolutions.com>
 <20261221101846.GO7232@e132581.arm.com>
 <058746b6-6b46-49b5-95d5-173fb9fb24be@arm.com>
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
In-Reply-To: <058746b6-6b46-49b5-95d5-173fb9fb24be@arm.com>

On Mon, Dec 21, 2026 at 10:41:16AM +0000, Suzuki K Poulose wrote:

> > > Provide the peripheral ID in the device tree, as it was before commit
> > > ba345b77fae7 ("arm64: dts: imx8mp: remove arm,primecell-periphid at etm
> > > nodes"), so that the registers are no longer read at boot.
> > 
> > On i.MX8MP, the ETM nodes have a "cpu" phandle but no "power-domains"
> > property. AMBA enables apb_pclk, but that alone doesn't keep the
> > associated CPU awake.
> 
> While this is true, there are a wide variety of AMBA devices and they
> each have their own bindings. "cpu" is what the ETM uses to bind it
> to the CPU where it belongs, but another device could have :
> 
> a) A different "property" to the CPU

For (a), the patch leaves ID reads unchanged for devices without a
"cpu" property.

> b) A different meaning for "cpu" property.

For (b), the common Devicetree schema (dt-core.yaml) defines "cpu"
as a phandle to the associated CPU [1]. I asked AI to check the in-tree
DTS files and couldn't find any AMBA device that uses it differently.

> So, generalizing this to the AMBA driver doesn't sound like a good idea
> to me

We'd need to add arm,primecell-periphid to each affected platform's
DT, potentially for CPU Debug and CTI devices as well as ETMs.

My main concern is backward compatibility. With a DT-only fix, newer
kernels could still hang when booting with existing DTBs. That's why
I suggested handling this in the AMBA driver.

Thanks,
Leo

[1] https://github.com/devicetree-org/dt-schema/blob/main/dtschema/schemas/dt-core.yaml#L26-L31
