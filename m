Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797855143;
	b=bZ3sX5IiSMuOIHVA1B73H67D1lZoxskpfIORdqQRuVmoGsgNT3rK7bEEXQ7r3RddmLFM
	 QdYqLz0nYpM5KZY0a7anAqVhp8hIz+rjmpO1d7NdfvM0szYymHomgaUticAjW/rjfiZwb
	 m/apiWYWL0HZGmgWbvcUpoXi/UhNnHOzNiGPdviuz6yFtFJ/CozL3GbLCox5wv4PIya66
	 CBtyoPBBehOmDrvpIDDaeawhvZxAofjOCF33+R2XuAhIqZmx/odaYgcA/MAOzHpGKuEdh
	 r5r5Opb6BA/hkjUmjDif7jHf7IqNg0X0mdjbPQVfffkfiPU7qvC3kChRAJQUwvm5rgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
	b=m1caJ6NP3zw+cWD3vXEBIO3Jk97WPpeVgJQkKQ5O5ckc6LeOUq72MzqnTXPWI26w0Emu
	 q7YyFd0fayoMtpkXM2ZMojiKtXHPU7bY60ssyEmCeiGEvB1ATJ/Mpl4WWJNrxJ+WBFSmc
	 4YOXHJ7/i7vfARfuyOXXUCOeAFXY29FvW4mrD4iyD8CqiNmvqPWSrTECjqQl08FxGXLoJ
	 6qUWpwOduGy/9LtnmMBedPNeXWLXOGyrLPQW9Pz9vBKwjI+z5GKba+V4dLR/JZlKjS9K0
	 ly7TK1nPQ/xqFFtC+qtNjEw8grgBC2UAy8Y/lDPfnPKRvChLdbMQXHfO+Ba9t/wO+2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It7DZgxP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29C4606A332
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 12:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29C4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=It7DZgxP
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b51871c5c4so432017b3.1
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:12:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797855142; cv=none;
        d=google.com; s=arc-20260327;
        b=Ba7Kuk1RF9ACt9dDUjKmw0LbA3QX86EPayPRaI3lyqr8lIOzcNqaTeKjNweX9PvC53
         d/Vfn2SZLul4GCo4dLsxq5shAb7fNmYTuxb8AX296GgNxf9UBtISNqXFBToR7QekYdyW
         lT79/lSNPiBuGEbxrRdkFKMkl2hhoIZJzFwGJE6jXcCBzFmHcEbc9LRgGrTR38QWr0GS
         NPf03/3gswhzQJcKS9V9tPx8vC8CFecxfMlMRbWY+xc3OocTva4XszIL07pqMoybe3MD
         hV5FOtGn5SFyCxNnZxQpiQdMyn6/vxZhIbJXS94EnO4TOq7ucNw3ccDqsDGYevXAIHLK
         3AWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        fh=AZCMvbDQd9sNhkbu4x62uOo8vrEEVxsxNK2WNbiOr68=;
        b=eLuO/XV9ZMYbG9KUuINuSgrKRvPyfH2KfArlZkIqyv8JtIf2dMJMBQQMi4dJWTyh6W
         YIkMgcZEVMIWtnrVdbyJuYqYYKqCNrHd+FPHZgBylv2DQhVmcJSUU5+96ljJHtwsvvdy
         RFzngSHnvfzRGWduCP6GLQ2iOx+W7cCrgRTffYni6Y03QCwHmncYSaIbLTyUJrmOsRF6
         eJqbBFOLOifQ7tnTtWD5zWaev4iRlYWgrdCHhtQnDer1UJ1JxblrN0QhvZEHX2VCl/l4
         iuhhgaD0Abos6J1VGz7b/NRdlOxnBINB0QU0V2DKKJNlKgXHBuv3Pfu6iqxdx7TGTa7W
         CqyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797855142; x=1798459942; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        b=It7DZgxPcoOfpPQ/pN7OJYC1Qnv5QXWKWHy0FI5r03WFWIhMtqHd1kojZMWjTrONBw
         7s8uCIZcRbQwuvkAirHFEuOe/X5gpMMcxDOjDHt6H6HoO9PdbvnhRQLobaXg21WgePdu
         gUh2RJushW5UqxwBxA3uuJLk7poCAcmX1ttMDm6CYftEjdwVkXvcnCF18EXjIiLzHp9o
         EWLv1rVF/okUWvloGiH6L0VuJZx8qFds8TXnPTQIwzCtPEjQZBEudKNhBEV97cruVBe9
         2551r+lIxHnx8y/jkNAs8IRCUu/gdwA8D1T7LwxQk9B+NY0bpznTMOcx8rqT1UhCZtXP
         QFhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855142; x=1798459942;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O+4kjKEYbtTHTIai8P7s04EMJdoyFnaS6/FhvKcmGu4=;
        b=eWplMYIe6ir3gpfquiqY0ZZgpOyJWIyY44IFaKREhFtr6Yi7dKRul5c+0eQj+PJttt
         D4h0+2X8lIh0xBljtvvuPAB6coiZVx69Q8bVCqQvMPrAZI3HIZBsX98GKbPhD6bbcH/j
         bTuBlmo3Bm7Y7Y0A3Gm6kFGfDP1dH9HUH5ZiR7oDoj94NcwtP564oNxBGBkAk2dKk+Zn
         74FLR5UWkG7Lkayc+9uUu3zQq3Ti2Y1e7/bsNK/ARJuqjizD3x26zm0RW851kquHha2n
         raAyVFncybwYvZyNJIFWFhrcUN77xHHIe3FWuxQyu5Alm85yhIK+tv0dmuogLkpUBMPB
         GBHw==
X-Forwarded-Encrypted: i=1; AL+hErGPAvkoaF9KIITpI7jf8NXwnTosdHXNniUVZFYLCJ97XS1CLCLeU6O14jHyJwPeRNWDxpAJyh9Xww==@vger.kernel.org
X-Gm-Message-State: AB4q+uG3372Bi1vnqtq7WfStYzE47ivVBI65RwoHqaoHuTg87TkhHKwb
	hn1GkuIYXABbvJTGCG2NhZj7DHo+0ycp4ebK6wxkx9OyLcGMgMK+lQumeRBnF+7u1PQ9D4rDnh0
	XWgd1ZJhvLVJTN4fmtOYFsWqRnwCeZm8=
X-Gm-Gg: AZFdTZdh8LPeBJPHCn0tvBIi/8QEub0RD/m/9UmaOhmbcZqHwIi/fPkGrLI2viHv1gx
	CqS8mDENNIXfiGpDFbokuyez+y0EStJdhLhDNZXlEZMxZ5/t8T2f7A+HMPIfGZh5PrxQr/Cy9+p
	3Mchsj4vLLLZEeRgzeYcDBeLlAwRG4hgRoIVWqHDHmbMUqxGg6gvO6AZDPEd3ILEyRmnwiQCJ7F
	IWEMA5BO8esuvP5kFBExrLtii7Aktk0g/f2aJKFFYvKBI9hGciZpbY+k2ZdSMH4/ejQvdzU5Tjz
	Kg0l8PZ1+NBkVCXvRKuzmeL6QPevqFba/G/g7Leivih0/ac76zVfQrEpcYr09Y7J999afJJF2Gw
	CijOYTrUXfa08zQsmZdHJxat2RQkqOWyLLCr7tEmIU+BTuNNd6dPb/ybbhZLoFdi/luBgY9OoLr
	Xqv6H7B4jh90852rwX37RosCbxt+bERzdLGlN3bX8NLaE16TL/rcGXYfQ6FBpoaO1SAKKEJfz4Y
	IhRd3ryTTRu6YMbkxOL4g==
X-Received: by 2002:a05:690c:6983:b0:8b8:ec8d:67b8 with SMTP id
 00721157ae682-8b8ec8d6922mr20109247b3.6.1797855141866; Mon, 21 Dec 2026
 04:12:21 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
In-Reply-To: <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 21 Dec 2026 13:12:10 +0100
X-Gm-Features: Aa3M54od2th2m2ZroZGurv6d4Eqa7Y4QfkxvztROfwCShR81viE7GSn1-5-HmKc
Message-ID: <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org, 
	ilia.lin@kernel.org, rafael@kernel.org, viresh.kumar@linaro.org, 
	ulfh@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, 
	angelogioacchino.delregno@somainline.org, devicetree@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/1/26 10:34 PM, Robert Marko wrote:
> > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> >
> > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > calibration fuses, map OPPs to voltage corners, and handle CPR
> > interrupts to adjust the supply voltage. Expose the corners as power
> > domain performance states for CPU frequency scaling.
> >
> > Keep controller and SoC parameters in descriptors, including callbacks
> > for SoC-specific OPP selection and array power mux control.
> >
> > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > Dybcio.
> >
> > [Konrad: rebase, a whole lot of cleanup/fixes]
> > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> >
> > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > ---
>
> Dmitry picked this up in parallel - can you rebase IPQ support atop
> that?

Hi, I saw the series, it should be possible to use that as a base
instead, but it's going to need to wait until after Christmas.
I am worried that it's going to stall again as it's quite a huge patch series.

Regards,
Robert
>
> https://lore.kernel.org/linux-arm-msm/20261219-cpr3-gfx-v16-70-34de6f321794@oss.qualcomm.com/
>
> Konrad
