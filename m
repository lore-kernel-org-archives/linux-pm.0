Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052146;
	b=mGZreWGJqtrUYDao5pNaEvyC9Rc22UB4E/4CXWGZ2mnU66A1/+iMCbgSAXe6nr1K1oyP
	 U9y4k3O+/C2LJEL908g1Mr0Cqhg4D7SlOwWjkWVyiNAxLfSVe1PbWzygXrX3R8f7P5cOa
	 D+7hKZtInkHmI80iit5y+g5BBu6ZGg+Sjwqdyi6WJnUFV9m6XvJwMHHZpEa40JNPnCYWI
	 mS3SPval+igbOAnlMdKmywgzpKNv9wo5ic1kjvTP1pYB8bDP+f/Htk/t8L7AcjbUt+/uU
	 9K2D+kOzLPqE8XgDUxjAOdgWmWaIp5YpueJ+spA+4mgXZnMZPR35D5iGmVX8jZ9LiYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052146;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=sOh3ySfhLSeCd3P+7CGMrdSJS/N5yUyI8Gvx7uNiiJ8=;
	b=5ZjM/EJ3s5Ah9k+u2YlUtZKSQtKXmYeFlLYHDpwhiSaqeDl0CUqdtPPib9fEGL91z+VT
	 a/iEjIH2atl0ecmhb3TkJDJc/tW4ubg2hN6RXbjc8lB4n5sFELgW5FDFkvuR5h2CdFXcy
	 aG0nOIfZHT7zmw94n8hSjIdYcO2wNlClXKbTjHBDxbuXEjV5R3d/j8NxP+m0RClkNEfZo
	 oSCZygF8ntB/THHIlg0NB8Kq4hI97Abq960J+2ZAO9YahBNaA4PZz02e9GkOisq1ON/Vq
	 7dIlHX4RtI9IFis2VOc151UOhvc6iHporXdHR1LkbzSs9sYe0THQ3Xup0UaEJHxyW/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hx5GEj0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D406606A320;
	Mon, 30 Nov 2026 15:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hx5GEj0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFCD01F0089B;
	Mon, 30 Nov 2026 15:22:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052145;
	bh=sOh3ySfhLSeCd3P+7CGMrdSJS/N5yUyI8Gvx7uNiiJ8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Hx5GEj0A/RghQ5H9fqax/snG18BbWtWeLKKZz4mqfRe0genpWOT7TJXaIDVNfR2Za
	 WEhqIdOXixohOEflX5Zad3/rb4tZ0mvOT6dclIgSyNUjnQoTepjJ17lI3KexGmx+YB
	 eHhZc/B2cpNOlhOeJBTEE6sxdynMg2S6F520SXParjRiP0DntbpVrk1ltqoGArMJLp
	 YWv2y+OPCW4DY+ro5Vk0SwwWyxl9EH0p7sdPi6Gx0jmmmIrzx40OH7UB2TnIEHgVnn
	 QHqtajMmBuuk4YUfMTeGxK1ZoQ8+JQ+fvTHDmyv+8tgRaA8t/xQAgYgigaJnsENCNG
	 LkoxVWzTrr//A==
Message-ID: <8b7c5be2-f218-402f-b2c3-2745e1e5c53f@kernel.org>
Date: Mon, 30 Nov 2026 15:22:20 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>,
 Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
 linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
 <Ta21nlO8CyD6OzwMDttAGTbGZTmJ22QTp3rqlR6bGZpSVvapy2yD26-6cBNJW-Rb2alg-7-lkZIBC_UWcZa-CA==@protonmail.internalid>
 <90ebfb59-3333-432b-b735-2e621bf15d10@oss.qualcomm.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <90ebfb59-3333-432b-b735-2e621bf15d10@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 30/11/2026 13:22, Gjorgji Rosikopulos (Consultant) wrote:
>>> Signed-off-by: Atanas Filipov<atanas.filipov@oss.qualcomm.com>
>>> ---
>>>    drivers/media/platform/qcom/Kconfig           |   1 +
>>>    drivers/media/platform/qcom/Makefile          |   1 +
>>>    drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>>    drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>>    .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
>> Quick query on this design. I thought you Gjorgji and Dmitry had agreed
>> on implementing this as part of CAMCC somehow ?
>>
>> I guess the conclusion here is that's not possible / undesirable. That
>> said looking at the volume of code here I don't think it should go into
>> a clock controller.
> The CAMCC proposal was dropped. So this is what has been agreed, based
> on my latest knowledge. Separate icc provider is a way forward.
> 
> ~Gjorgji

Great thanks I think this looks a bit more like what I would have 
expected, just wondering if you guys discussed that further, seems so.

---
bod
