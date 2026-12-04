Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384801;
	b=ifuRZ2ct1R5GNrjl17MJMz4VjjAwxoirGJaFgpBT6iw0BiwElfblhTlsxpQN7zZQMHP4
	 VnkTjSQPQ91glC8hs6zwggKE04ynewnmIpNuv1IohycRlV/cz/Ma8ac6fltDNsIA31uWN
	 CyjyGtV4/2wsAWVd70dJ93hd7zNn/OMmltPuLVYzIqzzUbEjWhdPa4qonT23zYcug30As
	 MX87a7+l0zqTiB7eH00Wnp+9Y9fAbV+gADwcnct5cWrhfZMeVcFcESIrgGXU+O0tzYtRM
	 jHQdzlr7dY+M6/OQstQNUIWOwJkdZeAh1dKtJ++ESDriSaGVLclL/rdIjf5B8C/9wMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384801;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kccSIvpXr0vUnH7bE3d5SdZBjAdn6hSuRh4hGP+rN1Y=;
	b=QazVRmIAlPuM2y1ssk2SALAUq40LRtcCWp1M7btdKRP+Kx0rJjhD9bYsXYbIKhUavWLW
	 7TDWSEtug8T5EV6By3KOKalQkf8lIhU9hQvgBmolp+GKkqnmOiMING4Cx+12Qzvu9+sqf
	 1wAUFyEPijmAiqpdkFAXLH9GGlRTcOgs8rLECS6zdHdvOdmFPXO0bkXmDvyxEj9U68sgT
	 Xt2k8kvzlNNAj+rnlJqufFqPGpR6aAHiEeY9mlldXJud/0K7rdIGRQfrqwAfYAIw4TRBf
	 gl49Co2hinY8BOKSjP9CGI+3VxMfdqCejGARIY4QYBkz8kZNd4EIeh79dm+IX3wjX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=buqKstDT;
	arc=none smtp.remote-ip=79.135.106.29
Received: from mail-10629.protonmail.ch (mail-10629.protonmail.ch [79.135.106.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6250606A32D
	for <linux-pm@vger.kernel.org>; Fri,  4 Dec 2026 11:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6250606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=buqKstDT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796384798; x=1796643998;
	bh=kccSIvpXr0vUnH7bE3d5SdZBjAdn6hSuRh4hGP+rN1Y=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=buqKstDTV/kmjNok26XK3uPxn+a7QSK1ic/WkUARjDBfAoYjEFQdzJFCnJC3TEXxR
	 jSQU9q47wUJrBYAJSFj02iRUkbnznT78tEuw6B4FlWJ6fQBzizrwHhVpFBkqt0QU+m
	 3aKmVsfDhi11ITIp7kYHe2sgB5irlUAXXgsUbhc1hrE6oqvGgihXj52zM9mtOfIu+W
	 6nNf3gIn4JTZtU8Xj5f5cbPjSE3wjY4x1CjrH0fdjHfXiLQKpwya8i3ew+NlYHVoY6
	 yOyNExylxbKGuM2VsZFwo1+oMDJMcpq+lyxuwy8RyJblbnXjR3f8Cx48CvUqSt2n0M
	 fCspfQq8Y7PZw==
Date: Fri, 04 Dec 2026 11:46:32 +0000
To: bengris32@protonmail.ch
From: Roman Vivchar <rva333@protonmail.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] thermal/drivers/mediatek: Add efuse calibration support for mobile SoCs
Message-ID: <i8wTZCUZPnZlzWAZh8xYdHpyqKGuvFQm63mgwsFGmLgAOFkOHSzmtnWu9VEPwbUGX-SSW-B4nxgbRQGsw6EahnEr-hrnR7KgAh_42sP0TKE=@protonmail.com>
In-Reply-To: <20261203-mt6797-thermal-support-v1-1-19595fe11814@protonmail.ch>
References: <20261203-mt6797-thermal-support-v1-0-19595fe11814@protonmail.ch> <20261203-mt6797-thermal-support-v1-1-19595fe11814@protonmail.ch>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 2fd7e800c2e16275b97b3256e454c8bfd8d94083
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Thursday, December 3rd, 2026 at 2:03 PM, Ben Grisdale via B4 Relay <devn=
ull+bengris32.protonmail.ch@kernel.org> wrote:

> From: Ben Grisdale <bengris32@protonmail.ch>
>=20
> The efuse calibration layout on mobile MediaTek SoCs (MT67xx / MT68xx)
> seems to sit in between the V1 and V2 layout. Whilst it overall is
> mostly V1, it has additional entries for ADC_OE, which is otherwise
> only seen in the V2 efuse layout [1] [2] [3] [4].
>=20
> The downstream driver's implementation for raw_to_mcelsius uses a modifie=
d
> version of the V2 calculations, with differences being: VTS value for eac=
h
> sensor and slightly adjusted constants / slope correction.
>=20
> Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/medi=
atek/thermal/mt6797/src/mtk_tc.c#L326-L659 [1]
> Link: https://github.com/NotKit/kernel-4.4-alps/blob/master/drivers/misc/=
mediatek/thermal/mt6757/src/mtk_tc.c#L257-L570 [2]
> Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/line=
age-24.0/drivers/misc/mediatek/thermal/mt6768/src/mtk_tc.c#L280-L643 [3]
> Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/line=
age-24.0/drivers/misc/mediatek/thermal/mt6873/src/mtk_tc.c#L212-L584 [4]
> [rva333: select calibration value from the struct field instead]
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---

Tested-by: Roman Vivchar <rva333@protonmail.com> # mt6595, mt6768, mt6797

Best regards,
Roman
