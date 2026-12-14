Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797222688;
	b=24WlUsncp7pA7VrDH3Pnft3wLd3aWxlWwDDnQeD+vvbgo9DAcqHSJvX8JZObCM5Wx6rR
	 GVtrXc9tTdvoO6fEEA7FntHRXCqhXmOdXuIpx8S7j+jNoeVpfbAHLrz/g53FZJjrvogkF
	 acfNgXa9C6eJWYmwnhEmGSO6azTSOkvg3HLLgHcqnIbGDkdmX1Jb0aAYr3Loam6vkARFS
	 SRBeqxX+mXGUvM9F3ca8KRd4ik8KFZEM+CjwEkArN7NwSorVWoQolOuLDhl6VDGLrV7GY
	 lwAU/+ydfaZTzGPKPzKxHJafzfrvV2hah8cCUQZj/wMAUMS4TTUD3Wbi8TFZ1bYllIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222688;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
	b=PPpTew1wUyN/TiKDPihtU589ehvfkAHLkOe3nDLWG0+lyHiTkrIbZ1R4RjY99BYERVoI
	 y/xm6gR46R/9aXyyoi241WMur+lTghLaeWYC++5daKrvzX/DoEAU4KxBY6Lh/GVrISXTk
	 lRL8RUb3AzyLeH6Gh4a6IpRGatQEJzl4tUAp73T9gAJr/oDFDZAtqcP7NII1YdcJUvqlz
	 CWB7Egqyc/7uDO/mNu2MEvrVA6aEf1J22j8rLtmQcc8X+2Fre3CbU1PcodrXLSsXycW9H
	 lPkROLdTucF7y4ZgliXWKIIjwTiJqf9T194uQ2Zgb+99dfiPpsUak/ie+7zXGAlZrEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB;
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819F3606A329
	for <linux-pm@vger.kernel.org>; Mon, 14 Dec 2026 04:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819F3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyM9LeVB
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3676689a12.0
        for <linux-pm@vger.kernel.org>; Sun, 13 Dec 2026 20:31:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222687; cv=none;
        d=google.com; s=arc-20260327;
        b=S+z5YAdsOAT6TRFOOi+853iTi6rhbRBtV62s+nPHTZInpMZ732c8Blbtq6KvXkEYJw
         W4u3C04Jj6e+5VdkuP/hHBmBBprKn7/fq8aQj8QgG8uorzCFTL/Dx3uZi16FoiUDIk0y
         9fxtdLKWHgiZI1a7HBlCR5uyZaD5ISRziKiN3F7ebp82RdziTAK47aaqP9Dx7no81A8G
         0KIQWP8VrPs5SA+rGUd2o5untNSbYrOMcJhzwscJ6vsW4l8s8Ge3tyFa7gJktLsSxAbn
         AHtXg34fzGJTUP89jTSgaWXjDEJtA8yQ/l+GoAIwm4rulCiQpWYGwkgdf3zo/NNZQH8P
         sC6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        fh=Pf/khFt0UhgEqZQXmugC8aO/MDmPVHDnIwGoPGwgMEk=;
        b=WHWbABJOZee8xHbai/nc0c+idb8OfGxsytzd5iYIHnSVtT+PNKQ9hdp0EIyCWo99B+
         Os2dQ47tpIUaqzOBrmfE6U3PWQY39KdcIG4QAuJC/YwE3W+Wip3YTb0FWlg8Qg2pFCDH
         w3FFQBGnaB7NBZh1jIJ8s99vkm53EbvgZpKWnOqTATtA8uI+azAu4p2Ynt+kNCvb0uCS
         9AIWXofxGfw3UKUknGxSC3qA7iUN+5tEx+gkPcnTscJqwZnBDBa9zSBLat14/RjQc7q+
         IdZnRdLqdXWRNSdX+Uub05pU485hkokdYZ8Et11TgCOeP93pOG8IjrA67VAIr3tUc4kW
         A8fg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222687; x=1797827487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=IyM9LeVBFr+xq11i86T1q5JvaBF+49YlS3MpCx1M8PQIGZXOjYQEu11vNAgXW6syu2
         tOgYk25ivztYt3H5JEHrOPhP5ruSBEFB3/bgA/uhwiXE5+yXBreO1hH9m08yVnD7Mm7Q
         kd/tSU/eGKDGvctk5JZ3aa+jl6lxDTr2cYGqCTamiXe6iX38l0B/VRodqwix4LaaO8UZ
         dQZ1iBp18AjZj8mMeZl8i/ISDsnrU7kdZ78B9Hu8A0IcxeTQ8ChHt7TbRB55g8Sd/nH+
         e5aw+97NiyrH13tK6NSNZk5a7Z5BKMWuZymEKFopnwX1CewGKYSHmEwB7+MfGL8Sl6S6
         dq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222687; x=1797827487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzZ2E5Xw38HVFhuGMHSU3ZPw+JYSCwo9DXvii/gyS74=;
        b=oR3+39jGltez3qqK+MhAslxh5UAIrbUY6STVLgpcUkEYHESHXkTcIH0Cl4EIo4vmpm
         s6THYsvV9ge+R5nNMejU5m+qNrOaaJOvuvDK24/x3sbltbbw9vdnI4TBo/X+cgrtVelG
         Q/R7g31MtnZ7wSzJiVDS4dF6DgUb0yIAKb23b1DX6zppcv2fhFw4aIlD1EXDO6ubB/lu
         B3LuAlBDVdfaP/hDJwwPUczbP/ejcBayOCSHBtIV00nAtQTEKYA5hQONXFk5nfGODWuH
         CGBPP6stpW2vcjHLMq+E4YHOcHdqbIvo074aklgRgVZClYN4+6zNIzdzo/pTq5suZK5c
         bIcA==
X-Forwarded-Encrypted: i=1; AL+hErGClAAL2MdedWxPwSKX2vGk3+FF2dQtr2OuASmRuJVylAPlD9OhTPfMFLD5jXMPGcho6IjwqGwqEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHfwX4aWtAHTctyqhDSU6epa/vmvktndN0TEpzWbvEnEwBTNyQj
	kYEYqpYK9Rwd7YZghtjlFcGTAbCjglVgzf7LML+mrKOnRHlMrcgo6UM/kZOnwieey2ufnMHV48b
	y/7YOFJ96kdNT9V+fu/xzw1/iUpnFa1o=
X-Gm-Gg: AZFdTZfOSg0/GSeH7HvxJ0Yeenox5SrWDyEVDkK7H7VkUhzz1qpqrhlM4I5vpj77iZ1
	PQGhUzs9Y0sV6TNboBnQ7aUhRwMug+R0JcAccS6svZxSRhhobHIaj0dYU0ySj2p7NoJSPT9taUU
	rE1jWVoTqoXDq1kegcA1xqbbIE2TZtQk3/50nf0Fhocb2bmyIEsEVgbL0SEkNBDiRSVyYzT7csd
	Dwk7KTkLbH4Yua9aJE5i4CXADKlaf9wLZNCH1XSyxoj+wJdu1DQM9K+kBYI294jNH273kov9que
	ERZgYJkViYj0tU7Qtf2GBUxlwK2qYRgsuGJDy7ZDv5rWc79p8k6ABY8gF0SpINkYZNX/9tjhX6e
	b2j4HKovaQEAYx4ItdfRdnbuEGC03eBaBeOdRwKyBNcXfts4ZFYscm/VFIXHRcYik38QIk1IiGM
	vi2gXD/vpSDJXd5Hc8WCgTYqXQkXs=
X-Received: by 2002:a05:6402:2b91:b0:6ba:b340:4d1 with SMTP id
 4fb4d7f45d1cf-6c3c7510a2fmr2476112a12.21.1797222686629; Sun, 13 Dec 2026
 20:31:26 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com> <179722005695.1366814.4337619772375882019.b4-ty@b4>
In-Reply-To: <179722005695.1366814.4337619772375882019.b4-ty@b4>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Mon, 14 Dec 2026 10:01:13 +0530
X-Gm-Features: Aa3M54oBJJaYiPZZPIb3B6oREGBJtamEHLWGGaTmOBcq6fHhxW7GRaBnvR6cLhM
Message-ID: <CAA-+ukJoeKbr8sphqCtRCmf5R+0SGGEcWZg6L3UwanhTzTvGeA@mail.gmail.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
	Guru Das Srinagesh <linux@gurudas.dev>, Viresh Kumar <viresh.kumar@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, Petr Vorel <pvorel@suse.cz>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 14 Dec 2026 at 09:18, Bjorn Andersson <andersson@kernel.org> wrote:
>
>
> On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> > This patchset introduces foundational upstream support for the Qualcomm=
 SM7250
> > SoC (internally codenamed Lito).
> >
> > SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featurin=
g an
> > octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cort=
ex-A76,
> > and 6x Silver Cortex-A55) and Adreno 620 GPU.
> >
> > [...]
>
> Applied, thanks!
>
>
> [1/8] dt-bindings: clock: Add SM7250 global clock controller             =
                                                                           =
                  =E2=96=95
>       commit: e0c8b7ba8cdac9cfd28a96139d2061d70c28726b
> [2/8] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
>       commit: ed1e900a76e022c96be0cbd9254bec998db1fdd3
>
> Best regards,
> --
> Bjorn Andersson <andersson@kernel.org>

Thanks,
Sreeshankar K
