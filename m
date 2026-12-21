Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829086;
	b=U28Rwda6bJ0m0sUV/XX43HML34cGxpKAWDxHedV+iplyWQtVp8YGzqpQrzJ8CoePN+VW
	 g83KwnBFpY1dWZ7mslBsFfXFy3rtFUKYWJ4wOR2tAGHuWDID3EZUNhvCrqR6vXiBe0sBo
	 v2u6LeFsC/OEA7j3ZkSSTlcEwVj392DeQlrWRmZMc7ixxzvtiVzT+ctKKk6DR8veCor1W
	 dmMn3lzunkiLe3alEuKv9HTUzT7rpAN548/HqE/6pTKNKzoIgqYz4sALi2zL0MjyWvXnu
	 eWcBZzhY17Cq2OIcTAMkZ6S7ChRwv+VS/ui1l5re873e6lpH6yr1FMzlJ49GVevA7SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
	b=iy8/wKQGZ4lXot2Q5LqEWinM/T5nQlXpUJTOwoNNJdOdDrcv1T4WQmzdDRe6LVTjPHHm
	 TBlVrAYt3BX7GnHI2ymRaA5GR6oo5ywtFi130/we2aq2Ji8bREmm23ZwjDKAoJBV6zcSd
	 QUaCffvxQPqRlR1kejca62+fzGfO89Db4PSPfzroaYUpd5KMvNdzsn+NAoPLGAn1Y9oLm
	 20xRMMkXJfBaREmbsut4UGnLRMPnFHD9LCQrwfcOkZ03D+nVIfTkiIlsZaFDwhldtOHj2
	 gVi1C9HOp58rcJM0rYdh4SFqu/D7+x30hKZb/7jHcorH760qqE0Ind4M8/lAxsS4h9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0625606A335
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 04:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0625606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=R3cYDJg9
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso2286192eec.0
        for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 20:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797829085; x=1798433885; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=R3cYDJg9knYkwhEqTlJbeLvn7f9XtaJAT06ww7iWyT09AV45/6/QSWo8jkmOo+Cw57
         NVQROwWLxwGjXgj6o9pXTxpQ+sK7rQKSpKJyaiTHvRY57xYN4AfJYiUgGfc6v1E+0aje
         +zIyXBxkS2EW22gsTTrxcJ9BHeIjHJafQL4ONaF9YHHH4xpo7XSjkpqZCHr1tzmtMfg1
         VXOG0hDe5VqQy6YDL4AYAAO3q1o12jlsORUhlKcPIqUtoG9EaHw/u0hU4M5609CvXURc
         dCbzPycRsGo1OdNYZ5PjwIZbmLVHVaNbH3YyNXRBpg8deEqzpd0B+qXtlMPN+jMvt7og
         HghA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797829085; x=1798433885;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HjYb+UqLrSH4oqkeJd26JIgw+luzvhgoQlnp2FYSVQQ=;
        b=ET7as5BCJJtyAQNoGEkjbp0Zg2uOkIyO36ly/wJ7HfNUwzQgYhWu2Q1USuMa09nn+V
         aj7tLTwCII97DEyE4k8piprMJDAc2fJMMm2OvxEOxkhKxnHjafMrbMwSHQZXn7DUhO9C
         R9bjhmSBM6UzLAwy/T20Y31NqsHD9KCe9R7iTW0EME9h8Ad4jUvKKTJVCgiIfojoSy88
         YW1e0xcshdtELEwhLMdVBRYRB/x8pTpGabzXQymcEQxoehp8em7U4klvpxOOSfHc/b+G
         f30W+MRnkr3x5OW05fn9oyv1pzVEvUy0g9JijdfHc4LMzVTyTo9yP8dIpRR6usDJa/tm
         aZ5A==
X-Forwarded-Encrypted: i=1; AL+hErHgcS0JiVvuu1oFje7RNPQev16sdaqjfeeXSY5ixP5kGssF1y1ALb1mOmkDWpSg22MjvK+gnprrSQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFo47vumGoCm7nWOsfqHetjfNVgFb+sPdCtJFn+MDG5knJIvbTA
	2MG69LhYq8FeusdA2iQgdYECYqMNaDBDseX9jOs5yJHUH9CnUs9Y2l62YvUytku32DA=
X-Gm-Gg: AZFdTZfGcVyJcAijzV/ixuLwt6I5Ql4bEQ0rL5M6sogIBKvxkh77eZ4cxYSN9eSwX1U
	BBHFlRkPFTmIkemJtYwEKXX/Q8X9gVXsr4WpuMwJl58M7JYcnUhA2/2vL7vILpUVZ03F3amt158
	vgL3/Z+/UmtcVM5q/Y5vI+Z+WGM1DgaYlg+5twtUDBLMwYfGP6veRnTbJhovsXmryPu0rsclDZl
	KEZL/qakq9/mul6VIDPLuFSJzxTUZosR00xPXYZ/7knDADUXpd5pyaKK6C5dJ5ypLX8k+mp34X4
	eby4ncswqOAft2Q5aLiVeWI2ah70mlBcKd3laRyAYaB3+0TmyakLKxR0fa/RyFq459KOIgYWs8n
	M78mgr6pIVrJZFDSNRTPBIT89znye22gLQqHszdt/4YCbUS0f0UKha/kRjdLFHjuCEjwbfVpVDM
	awQtE21p99cfa+yiF57sLurq9IY/uIkmSxsXQ9zPb8kF185k7SrRXoIZ4sUqSz0Erzxql7+uYFL
	bnSKk5kiEKH6Qwlqzwn03ij06oGo/y6KgPcfgZ2BtQ99HJuCmzEpdU0HHqeZfBezadoldpfy1V7
	Pe3SxEOmj4DCQTGp6GPFqmPE/7TbyLSBkUesjqQA2Q3eoSLeV5Yr
X-Received: by 2002:a05:7300:4354:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a9cfe6483mr8925559eec.5.1797829084620;
        Sun, 20 Dec 2026 20:58:04 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm20812073eec.3.2026.12.20.20.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:58:03 -0800 (PST)
Date: Mon, 21 Dec 2026 10:28:01 +0530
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
Message-ID: <ayix2UJqNtlvZtYL@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
 <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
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
In-Reply-To: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>

On 21-12-26, 09:53, Viresh Kumar wrote:
> On 18-12-26, 12:25, Aditya Choudhury wrote:
> > Document the CPUFREQ Hardware on the Camano SoC.
> > 
> > Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> > Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> > ---
> >  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
> >  1 file changed, 2 insertions(+)
> 
> Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

Ignore that.. Applied now. Thanks.

-- 
viresh
