Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992280;
	b=NUSjiOA3ZpRYGCtfTBli6gO2nk7QVIzfVmdQ3OgH7S3g+1E4keS8w/OBFvRKKRtSGmlo
	 DaDMa7uhk0QhliMZxB2eturyewjQAvTdiq1infKcEGv9gLnjMow31dN3ICosB7emWc/c+
	 2QjGTiV8GgttwSRe0evtrXJ7Dwcv5/Wk26GjHj59F4wEa0MtVIub/2O3MC6diUvLqlf0H
	 hpcowSIkzospztaKov4aFY1SzRjj4LYCbWrpaKBPV/COpvslkEfbDAACg3/CmDss8dRsU
	 3oPxhDcOzFClsl7KXJRV6EbNsy9WUaUvFt2Unft5xOxHuFUBSCKixaSSNTvcHgBKOvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992280;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=UEIDUONSGidlTrVtjOJ2MqwysANuc/qbmLZusp94L0c=;
	b=BB3XolYXxpl2MNwpbPaOb7wWmzda5jFXnJHDRoYIxlGlp3RuKyaNlb3aAl9rJ7CV0n6F
	 COLoHtQjhqiQvAnYE+rO1zV6i5osWFHxduRGUWXrfXZXY0ntTe8FDIcuONzczLP/rPuFg
	 54m0W++sC/b/5liKk+ksfWjiY7NqnuyjdjmNKCIB9REX6ufTfaCQsvqy2zOEDEaXrqdqk
	 Ve2P1BA/CskriWOJp4kZYzG2DL9tXFA83HMo6er9MEC58wJhB5h1VMn7MdVXpS2ELVzef
	 /F78hHQApKP+2ZeDxFtwGDeaWdkuMSCMkJP8HvZ0OF+PlrjBZrZpuln70GvCOtYrJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dawidwrobel.com;
	spf=pass smtp.mailfrom=dawidwrobel.com;
	dkim=pass header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=McqjV6Qu;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9D2606A31A;
	Fri, 11 Dec 2026 12:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=McqjV6Qu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
	s=protonmail2; t=1796992277; x=1797251477;
	bh=UEIDUONSGidlTrVtjOJ2MqwysANuc/qbmLZusp94L0c=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=McqjV6QuYEleI2sYH+SburbWaDambnT77PdnDlQQpipr20fs5cXLlZ7tOKQDBLvCu
	 RZ8HkuapHQ5kVEjK2r0abOunYBk4A2aUWM7nCd5UxrQR+hTjBM01nJvGwivj7miHGG
	 foSIAm9LMoody8BLHvdtwoXZbc58Sno98TImqlpG5PCCyb8GiAVa0LrCUmD+xiljYo
	 ejDucsD+Kvcx9B+OSLNHxawAKvbc8uM8UY614a5Z16sxYhzxqP+TvnVQ8G5oaYEUN9
	 Cx71m6D0UJAZSu2YTEcLqDy0xrL9BF3KSe+PY549ND7Jp5IDNmN+ulNOz+mVYY/IhJ
	 xdwD7efTjQ9dg==
Date: Fri, 11 Dec 2026 12:31:13 +0000
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Manivannan Sadhasivam <mani@kernel.org>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Abel Vesa <abelvesa@kernel.org>
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: Loic Poulain <loic.poulain@oss.qualcomm.com>, Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Kishore Batta <kishore.batta@oss.qualcomm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, =?utf-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, Johan Hovold <johan@kernel.org>, Chris Lew <christopher.lew@oss.qualcomm.com>, Daniel J Blueman <daniel@quora.org>, Sergey Ryazanov <ryazanov.s.a@gmail.com>, Johannes Berg <johannes@sipsolutions.net>, mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 2/7] bus: mhi: host: pci_generic: add a DT-selected flashless SDX55M profile
Message-ID: <a21e0028-16c2-4351-be25-4571e2af71dd@dawidwrobel.com>
In-Reply-To: <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
References: <20261211-work-sdx55m-rfc-b4-v1-0-760486466777@dawidwrobel.com> <20261211-work-sdx55m-rfc-b4-v1-2-760486466777@dawidwrobel.com> <47579ba0-0048-4549-822d-688b9a8da106@oss.qualcomm.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: a8d7fbdd3ff2259eb392dadfb372d2537c9f8ddb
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

On 11.12.2026 13:18, Dawid Wrobel wrote:
> On 11.12.2026 11:31, Konrad Dybcio wrote:
>=20
>> Can we not discern them by the fact that the flashless one requests
>> more images then? (i.e. runtime detection, no dt flag)
>=20
> I think we learn about that too late, i.e. it shows its flashless nature
> after sbl1, when it sends a Sahara HELLO, but for that to happen,
> pci_generic first needs to set the SAHARA channels, etc.
>=20

Well actually, my LLM corrects me here: it should be possible, but it
involves creating a catch-all/superset profile for all these 0306
modems, where the host either:
- pushes sbl1 over BHI, and once in SBL EE, serves its
  Sahara HELLO and the images, then AMSS,
- or finds the modem already booted on its own, so it goes
  straight to AMSS.

This is a larger change, though, and I can't test this on all the modem
variants it touches.

--=20
Regards,
Dawid

