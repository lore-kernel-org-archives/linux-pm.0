Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222639;
	b=kcQtIWJppOujZ0sezyzCVI+a/wssnZMOKYnPWpHEvpQVGHn4X6XwR4LSUN0duHXS5NWT
	 n/I+kP1gYk9JII4PDaE0VLoaaFyTy/9xUYJNE9AqLPgICjK9a9qZLy5kEc8yR63Krc/Id
	 /yimW73XpXQkuQp9YgOh4Y5djaTdOdWugKpvQHt+qADwkSuso9+/D2ipMfiYHAY/5qckO
	 DpoAMmbTJKp/sSrNSpJmBAeY9xGZhJxp9cJeojG9CiWaT1RayDUcd0MHoUW72Za1NY7Ew
	 dFh4kkZuZ094tAd4dsXMfO9hxUMqHFkMGdLgzPtMmBGpqmQCLu86KuU6t+Obby1Ixrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222639;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
	b=fQpeEZR1fCC/JknGHX4Ovf/o9gCZoqdRxyGpTW07G6bmg4tYxmOAT+otfi0eq5Vfepr6
	 UXvqHDgTiGXhYV09fRI1ChWzOG1eFjM+htnBKR9eg/GkeDQdL5Nq0b3odhFXOJNlNrkWk
	 jl6TN0xnw8me3/GTj0HRBKy4U6XqcfcKGwcYaOMxBM2Z0nYvL3geAovaOAgmmLyQsvdhk
	 0pv996lxCLeVPbyeMjCqFJ/RalrZxm9QMRhXNj4aG/Tw2ZwOI/rHs54aWpZmMx0zJo6Jf
	 uAglzJByNTI5Ox2Cn8gt8Tq7x3Hm6WLv9yaQf1w2qtoFlFaVlcSV33s6rKhqOEb6BMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81C5606A322
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 18:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bUXGkbjk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aGwEGPI9
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1hYR3980959
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=fpdU6S6PJOEkYJGlSH9laCbO
	vYCWOt16RLRxlhAY3FI=; b=bUXGkbjk9e6GxZZPD7jncb+i61poekiUWnhokTD/
	jo/Z8E3mFVK10h4HiUkTVjTmZ2ZhOZ2BQ0nR/8nq5CI/x4u0Ml3UoExxs0FmcvAt
	IuWaWnb1aNqRUYXk3d5CrMWdzrt00Tsms/jjwS1bcNYieeN8ncUGYVQNWOeY6tJd
	XWReUwAHyNwkHwPJCpXHXsELD+0GOksiTa1A1IKJdWlSjPf7CFxOde8eX6EPPPRQ
	JglVPEAvSVELY50fzVVKKlKIQpMTFBVVowToGkOkx0CEE9YbRLnnyIItOrWurkGS
	o0YtUhz9MWPChQw5CGPBySv+ESw8ti64s69JJShsc1jemg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g02c6j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 18:17:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f37c94ceeso632279185a.1
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 10:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222637; x=1798827437; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=aGwEGPI97c9w8jdBG1g3cbyK/J3gnW2af5tU7gpfoMTKfpGdQ7+jG8iom6jG9EO2EW
         2OgvmGOdYRxbIgJ47pJ9dPZXpl0S8RzCSxdsWRge0Bbx37LVq8j9tQk+L2jcghkRwbGT
         L6ol8ubP5wLb8DxZu1ORALGz1BmdJeTSab8ux641nONDwgTYSZCakkiRdWxoSybMdVwg
         WzQ7ehuMwI0n+EecRYD6G+rgjTrhasfzuubw/cp0T5avM+CGtrlQxwINjnNjjxUxlsgW
         hLqOnGpO35oMxgQcNLhNwe9xWwZZTx3QZwHAyXauhsQATT87mCZdoKqrVrK9XXxoQy6g
         TMCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222637; x=1798827437;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fpdU6S6PJOEkYJGlSH9laCbOvYCWOt16RLRxlhAY3FI=;
        b=Zczq7KaEnxDDeZLB0/ASPaxbCt3hRzh1W28ByPcF/teJx99QQ29tSD+PwQshJYYE+w
         EFR0ekRIA9EtcqEdwZtAZCtDGA7IPehFWM9GkpsqYJ3NRyvkfs91WFeOhTlDN0jJKJ3V
         WF/tuPAJdFB6jq+WGYlYAA880QevfPf2XAR1FZTJEFMLU3osJDqd3yfUCzb2UCikvG5r
         3P8MM8L05RAkNlSr/cH4AR2n6MNrBBnHMcHz4NLKN8gwaha2hY7wg8NXzjcHX2INqGcl
         XLrH9MXQkcPY12MTi9xx0McORe95TsynYwiFIFq+2k0EJ1KdUEV7x6UPcm6BHgw+qxpc
         L+6Q==
X-Forwarded-Encrypted: i=1; AL+hErHS00B3euQOVEeNUMoN0Aq74LDBlwsbSj7EqjZaYmkY72s24QUgelFGsrnNojCExoS9jP8+2MFV6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHDtY4di871w3F+wTtwSQk4EFGbfg/dSZxBmU07GBvNehCgEv/d
	HNrdvvfFwrUbHO3w1G+RNvUPp6aijTWYKf7utHPvNFR73jX0FtzL2YwTEWHn9/coaMzGpfsUPDn
	colSXAAaZkJ5sOkm/Wz39NCXU1FjP6WN37j0jXEWZLkdNSOyvyzXxwBIHKWtE7Q==
X-Gm-Gg: AZFdTZd2bxF5iD6ERfhyOAVPeMFEN9iTCxoUgUV9+gRM4boSEcVd8T+Q7mNZa+p8vxw
	xjaETKM+WPGn29ty14cydU6qi/W12lR8jeOFKkuo4cLh6bzWbgHaup+x8lCU4zvkxXQ/nR46jWt
	9VwbIE1h47Ap8rj4SGLLO/Uu9HIbSRDBzaKoGEeVQ++ZEDYYXBeqb4bjU4dBz++qpbnWOBOcXtl
	W5efzKxyGUUMxqsCC8q/NxojqMlXFksytO/rg2H6/aSDreq6udh/1J+h8lXpZeFzSsKutryQQeU
	gBMmvr0NLa+RBjwIBCxg9RgBVPOijauTdBbHuY/0YMHDRQ4Sm1PKAeBJ+p8/v/KIlQHtMHqNnpN
	TCtZ6K+tPVDHB71yj9sdFcuOfA3OkbInAoxd//3AqixJ1aFmvFAl9aWuW2CgDnhpR9FECoitxwG
	uPcUUmrzCGdPS3CSKoHvm8B6M9POR9gzYUugrPeBhU/cO04g2TPngbjHz3SvPqAO9BacgDTOtf
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343813485a.44.1798222636927;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
X-Received: by 2002:a05:620a:29c8:b0:954:e801:d441 with SMTP id af79cd13be357-955a32ce4f5mr2343810185a.44.1798222636480;
        Fri, 25 Dec 2026 10:17:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5af6b5226sm1930836e87.4.2026.12.25.10.17.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:14 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:12 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <wlxorady6gxruwvfnbxw4qosoyuaphnjbyaprl5gtxskgsfazh@gfwiiorcj37b>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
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
In-Reply-To: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX2nInt0XKQVtw
 icXsb/CjA8zAVqe7v8hpt+ufVmUvptEO+ob7ntrOAoZ8SBJeXdj43XygnaTsxzTHJ8Bia0MbL/D
 iOdQCEZAkRANMe/FZgyLN0UgMFrvDRBK+XJp4bfQkpyDnjjGHZZGCL+YurlFbAvoV7l0fwRNBu5
 1fEbpKNg2s/WRdJMZCLyUSMktE/7ugLRjSDj/YumR28f6LjttrCoDcj8bT4l8xMCJ0+wXI1sWj1
 SEiF2pxfIE/tIofA5vbI49tlOCA1BPKCdO3YldmJYksHNGnbMAYJ4L4q52McM/KArzy+jcJ+uv2
 DdTMCHEvPzeTRdDtSQbWpqStReqSR91TlLExx0BYkYloUO4iRW+eyyPfem53Ftjb7WgoFnoc/TM
 itH4fyd5jkfadDNlw3uQ/4g4l/xI5M8rfBHmIMfmM1MNsgclgaxSCt0416B+JBxD9lw/FN5e2eI
 vpMJG02rJxRkmMs12bQ==
X-Proofpoint-GUID: xvgKhL7UiAoVaY1NCedTedopDZeToNBX
X-Proofpoint-ORIG-GUID: xvgKhL7UiAoVaY1NCedTedopDZeToNBX
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2eb32d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=XvO8aFJbgqLWlLhfcPgA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX7fvqchtAFexM
 HknyIouenSkqAvAfMvH1PxolClVOmGzELwNFfs+RaRIk3Y/8XYHWHuqLD0D5/cQws8XVdTfYsy4
 ikIQDaPTk9iv9rCezq7g7hoX0Ga+0hI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:07AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> > but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> > corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> > scales the rail, the top corner can ask for more than the regulator
> > allows.
> > 
> > Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> > 
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> 
> This belongs in pro.dtsi instead

SG is another name for pro. I'll check if it should be squashed.

-- 
With best wishes
Dmitry
