Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826990;
	b=3e7Bxx/aya0mLQwAVOd88nIMY56BWaUGEj5eOFfUztsZQ3+oS55nQrLANrtgf+0Xktc0
	 9tDxKbLP7ATt7tGxFqD5acl3QRqLncqe+kkv4eHaAWLOO0AYcmrP2zHgaDZ/e8/lY0xqO
	 pvY9YiVzlAzs+dAMYUsYdwo7Jzxwxw5xxNxhMs+qg2LKDCnbM154/0bAC54SfuqbhWz5y
	 pIdp0CgOnrOfalVpUeQpnaW1SPuLBnJnu8vgaSfG0ERdTh6yHdgptztBrTRLXYWhoxpbt
	 ZN+83dkl37WBCHV6fGFValdikttiZGOlOMjDR3SQHP3jGOcvc4tDSDkkNmjC63jPiAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
	b=CGy06uBIMMfa1p75ZskzxNkCVuSqK/gVl+k0IT2LJ3ljK8MASYQ/wxIRgs8/U0PJb+Rc
	 ycqs043538tG6thzxS0hwV4ruhAO7+BOzew6AViJKQDmiqTM5bUmGhh59upswFyIkN/V1
	 O17XazsD73s7NWPAPtDEftGRc8FNuGKdfW9iggEHOQLkRJtGI43SLEx23mYg1dlUl7FkZ
	 MFayk4KVSK6+g3sjOpiCZVou4T46R4UAGvWju2W9PC9zVx8jHv842YAzOYh/8bo30c2PO
	 Ty4giv+6a9RuisDDKAztiK5wH0r5Y0s0d7/4P7Vd8VcPidr9Nl97Q2bOrQprdGMwv5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="swQE/qrw";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3108606A339
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3108606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=swQE/qrw
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so8074446eec.1
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=swQE/qrw0EOXUStq30ePXzwrGVl+ylcF6qkUXXuMtEZUf69mjGlxpE5/DwGyAcTFMG
         qrXu1HjOtrmuSOSwoSQvPnDU34RjcD3jq8HBunJ2lG3+nlPiEteRfCeeQUj8nrynsWqv
         4eOwyHDK3+2KgKtlWcStwb8JfWFudym41obuaW9lEBV0FilmoNxoVz3UG3c/KRGG6et+
         pxhu1HHuJFnLW5t6eTo+q/CWZxurAM1oJ62lohmH6ajniC2cnq8/narFNnW3VRwhKIhm
         CNjcxp+xZIn4Y/O3C2nZNK991NaPIA4q/wnm2ixkbcae6THZWkXkRUO3fR7uW+4wkATA
         eTuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=wK7z6f+XY5V4vK5h6oonmxJJJe0onQMYiYrxcvi3V2S5tHCgW7lGy6Ogf+vYvE/bcz
         X5yOtnqaTL9S7sOEc9qcccTWsmSTfMGxWIoIDsVYVcvDUT3EDi6dukziEMPjjJ8eTSAu
         ZavYPOW1rvmMWuYpcyPYn9yckkW9xiqTjad/x3NFEx/7GiGAuLI0j3Ssxurv5lXwDS5Z
         qbGAfsfShhhlZpTG+FVROcuH4vS45ii/a76YzhpDcC+Qn70WVtN3U/Cvt2ryh4JExAvE
         BHsz4CZCrxamuUXW69drB7iSH3VyeKKoARkq6v+spJG7UaIDQP5lkblJSW9L2kul0LSA
         YtZw==
X-Forwarded-Encrypted: i=1; AL+hErGzpNf/lz3NkzW0dDiTKq6SiCGz0oy+IW05YhXfFqJFZBw2VsjLB9haqZx6awVPD3V/mqOOmggRXA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHle4+G9C/hV68qrs8ojpTwUSYj0po/EaOKm6ja5AV89pRWjORu
	7xMjDI0IHKIgd5HJ0bv1xnZhYgBJ8eZ4XltCX7XzTsVvUwgNHb1OK0fUsQNUghXntvU=
X-Gm-Gg: AZFdTZeyULmqS7B8HK0KbQi/dM/GzMm6g6KCbyq0ZF7bC9VLo0sPNXRcCYIg9/kUdv8
	fAuGN+fZ8iaFYsK6vX0vxdcBCBhMEY7OwE0osQIk77Xq3OMv6QR0xsgjOQgUwN/AoHAeeCv4DHO
	X9+9MQXgeWyVB6rRXgeDEGC/Eg2IaIC5R/EKC26WhjioCNEPBFU/asr/cUC8VnSC6jMtgBkSPqc
	hGIuj/9+itwYDwkFHqy0gdPZKycnf4wVKYIV8MGSZYeZktAIsdvLcks/s4LVwG2NF4iMeVQEaXQ
	Q/QOqnzEqFxbuhCqFTUqFgM24Uxjk8YWI1N9MNAEjHdRtS90ra8ii0HrISawEap7z1k+MSqY3cc
	JqxVjZt9ga9iF4KkExmX+3u3vpJekMnYjaKlisnZblYWM4Usjb+BJj/9F1MPMedWD/cSGtt307D
	MVwsmWr8dX7PGUGGzN6tyhm9FrBgmzVxpKW3cASwFSa5XTILBK+Z0Teq4K/oJjg8uhNOtBkTqxP
	oyd653MtiGlOQICAR5HGrmOJY2kQy7sVxn9s6oqIgV7sJ3GaC65Gf44JRCVf1QiCqO0VWLIg/ir
	ZZm1dFuInmz0cuoJtBG65u6HUgAS4dereKiugH7EJ/eEz6igjnI=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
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
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
