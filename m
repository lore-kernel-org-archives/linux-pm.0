Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155719;
	b=d9BeoA2oNPZ7VzeRLD5vKzj7/aKqCktze9/cKrX/ag0WZ8RAavl1TYi1gXI3zWTN+rZa
	 80h+pPJcw9E4TWRY9Yf1v5eIRk/4WTH9UiNJVg5Xoab/pvSHBYgLtHB48Eo6N3K1gzRMS
	 Du56Y0vGD1jjpcrCOHJbkUmewBVWH7oonNxXtg89EVKmrvHs76usj6TX3wmhVh1rXXBLe
	 UjHKel7IiJflIF2KTgPiMG2hM0XGd2YXFH6sdSNkQZQoP55pvi0kNtMl5TCYu9hhnfoEP
	 vEvnPNODzPlK8JnjQ0Rttad3+W8RdjjBYWto0OXJiFkylulDcd6dRfQvHtUFSEX4yyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155719;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0dL7G3+qCg3QrzOelH3xIuS7W1k/pOn60PDVcq2FO+c=;
	b=fuVFJmiRBt4EQW9pujb5IZv9W3XrN9vnDdC99iDXz/a2ezkOmhIUeKKWPDCGG5vl7ykk
	 Aby7NivX2tRtXDwPNbRXFdOd1G0L2QHrWHKMJHPLS/uGnvc9wLcqMWe3yMHeOLFgemS0V
	 PKIVhaNSGw2nceSej2XjeuWvZoQgze8/EzwFW/mfc+jfKpvgrZ3QHjtdgWJhdg9IpQL2/
	 LV8xuocg7f0YEbac0umG6rXLhKusTzxc/VSNWczQCiphePL4GauDCMTD+dk4ph9OkWWU0
	 OEiRFx5HRgh6HrtpQuXw2WpEnVfKPkSF/ADI26YrZ2S/y25yZzO+cImIW+NLwL0U7Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbKn9q7b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50CA9606A32D;
	Tue,  1 Dec 2026 20:08:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hbKn9q7b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBF71F00919;
	Tue,  1 Dec 2026 20:08:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796155718;
	bh=0dL7G3+qCg3QrzOelH3xIuS7W1k/pOn60PDVcq2FO+c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hbKn9q7bETy2825CethzqrQdNQrQC3hAnCvkt3wmPzTKtvkvnjcRQ19xUNXZp22/b
	 PVh0jAJoi8kOl/1GChHzxppy8YxZqz4qwwlZIKj5TCFtpwEuzV1sfb1X4UIcImzWHP
	 bBFgpFcaae8k9o+u+8RtXk42xPOD6yFBlNJkIRQOLk8KAKOiOKfxipqYurVDDObI7r
	 riIi4APWJUmZyGJhboi2sXm35kjfxF9Fg+lnN2KRwsDD18s/LfpAqRUCAF6VGCkTsX
	 4XYLYaMKXg6/DYqz/Su08jIfFJkmPpxPToEY7Mh4mURBqdDMG98OkgFOQ/Fp3v0KH9
	 5RnCZjxAfJAoA==
Date: Tue, 1 Dec 2026 14:08:32 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: Lukasz Luba <lukasz.luba@arm.com>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, rafael@kernel.org,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Anvesh Jain P <anvesh.p@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v1 11/12] dt-bindings: thermal: Describe multi-source
 zone aggregation
Message-ID: <179615571230.3055720.17248988508778779641.robh@kernel.org>
References: <20261119094706.3439040-1-daniel.lezcano@oss.qualcomm.com>
 <20261119094706.3439040-12-daniel.lezcano@oss.qualcomm.com>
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
In-Reply-To: <20261119094706.3439040-12-daniel.lezcano@oss.qualcomm.com>


On Thu, 19 Nov 2026 10:46:53 +0100, Daniel Lezcano wrote:
> Allow multiple hardware thermal sensor references and associate supplied
> coefficients positionally with those references. Use signed cells to
> represent existing negative calibration values and aggregate offsets.
> 
> Document approximate averaging when multi-source coefficients are absent,
> with unity gain for one source. Explicit multi-source multipliers retain
> the unscaled affine interpretation and are not normalized. Require
> nonzero explicit multipliers to distinguish supplied values from the
> core initializer default request.
> 
> Preserve existing single-source sensor-specific slope and offset
> interpretations, including zero values and driver-specific scaling.
> Add examples of averaging and explicit signed multi-source combinations.
> 
> Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
> ---
>  .../bindings/thermal/thermal-zones.yaml       | 46 ++++++++++++++++---
>  1 file changed, 39 insertions(+), 7 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

