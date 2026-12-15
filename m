Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343272;
	b=peZc1WeWUaRID9mZtx4M0a7BXKhsg74DucrJ7/q5xMlUQGiLHiv6c9ahqDAVVsB5mopW
	 hlLIuUnvI9U5eNny7A6xdZwqhMh0q8YxHHQkEbxToaYoEX4gWD02JPsJ74kLii1bhedqD
	 ybg6BI7rjIVQcDGnal7dPqKfJwAbPPBKY+8AXhVwK29iTqUDJuwAF3lKLa2oPyDg+OAbE
	 nsecAAkdPHfn5TDHZhce3gmSCXa10vT4HMk5o9kgZiPBm8xViZYMAJvVKt+O58bYDNV+0
	 i+Zo5Eefx92cG1khiUMxv6Ai5mYlAyHbXHMYSnnej5W1IAqeVo4SQqmdg0HAJLWYBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
	b=DCEitVCJB+K5c1qryKELNPhdHqSQvLJlEo88bLhHUwR+vzvxsesOxATECkSJiG4/07op
	 QiHbD4pNqlLbVLOagqvgrVt0BXsR+UakmlMX6d68p/DyjewkPslraKS6VD19i8G0XX3H2
	 VU1ULOfO4V0GS2Gj5EQhS9LQ9FmZP1vMGYG0F6MiLCGH+olG098hZGzGOKYaF479gFDQO
	 H0EWWpxhsImbnodTs6tt/oVo5dpFHKYg3cN0H+0Q4bHfy4rdECT6Y0kw8ZBWb5TTSBHQ4
	 TofVvIokA0KksfAVFn6D7rbLRGKeoSMNQniaDiE0X+OLkJTJ5e65FYIfXmi2F6L9CLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yiep0GmR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILByC+FQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B360606A332
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B360606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yiep0GmR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ILByC+FQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DdW2602877
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=647j28u+zUpDcGGyLnlNmsIg
	pwbEi8u/MItU691N/4w=; b=Yiep0GmRnxHfVkQyzb2LGprkc8Llag1bF1DQkl6x
	z5f7syniEch7Iyrrk6rA6KW0ixwNy+ZQ9dIZ9mjvV46yPoGBInrzxVNATtlmmsTS
	05SIob0MBa9r+IZMpU3/DjbT9Llg8m7Q1ja7UMLG0BA3o7PTxTpl5xEL0yrf2/a6
	NTTbSgLseBDGFJonUoL0PosAs01fEPcCdQEZnriFZT9IQklFt6Kpc+AkrfN7VyDk
	xqN2FY/WTl+Kkw2tyb9oWndbnvVW6CLA92uLS2ZT2ihXKbqkrT3C/GqChjvCQsG6
	sR7dZpqTMyno1ojq/UXC98g27T9C1djBeqMBlzNjXAcZwA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1vs1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:10 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f047fc136cso237253e0c.2
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 06:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343270; x=1797948070; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=ILByC+FQ7KuAGM1xcazk5BWwTGS0Z5xCcntAbueX5+Hhf0e30Z1dfEszQb1sO0NMHi
         vf1EXqSwH8k9hwz0Kl1YZQjbnS1o8gHx4NyGkty8LgM7fhc2dsopY36eXHtbD31ZnZLU
         Jd+rV9OFy1DswYeNdHKx8U9Et3I1bRrk4U6FZ5527iMUNrAf58q2hi+lKtlnlKhCDWAc
         x+pgBRvHPxAfjPnQIVCEMCJAXFWApC9R6vly/9eyd599+dMJbv/7z+5xYau5XfIqcpl4
         NLjyyUF4JYKXgR5IOjp98sPvum7p4LYpjgfq8kWyauNsrJRYS21gSdF9EKN+0WZeCALk
         3BQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343270; x=1797948070;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=647j28u+zUpDcGGyLnlNmsIgpwbEi8u/MItU691N/4w=;
        b=Sioc05lhTquHLTxx/9Rg6Gs2DmNZqn+SNaha3abvzcntJyF49M/JjY0Udd9w5GlGT7
         0idu0v+uSZpOw6GtDQkA6kG+4R6O7Cw5LeklmjVHW+FsjAELCpmxwgKxgdZwpbKfICpI
         1djXLFfmBWw+fQ1zwsZ7L3ESwLCtqhVjcTubU0BOO7TJpyY57QNKILdnG+9seTTS8amI
         GxlLiIEJQBsbwhJJN8MN+sEoojmJS4u+StrB7O5X7rI5Jvpm9gkAhPW4lBwB7LineuyR
         3SIIDZyN75OGcmB5i6w+Uh4PTfOJXF+GmJInZHFTZgVmj9OxoYKyucPgqqdFay3KEbq/
         FOzA==
X-Forwarded-Encrypted: i=1; AL+hErEcXUaUE0TKyksfHiP3DXI+5YmZh5Fi3aCL4DQN7Jr6TUzHrECD7wUx1zjziwl0V5lsYpEvwpWblA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtTPDLhVXlnJDA28thyyUt5mER4viZSW2U9OxEuneiiRN70KoC
	ulN+8BLDeaLF6jjIm5he+s85qNMW9SVtifPIlmaXV36cCm/E3t3OeURb4BgNFViyJR2ywBQy0Vz
	BLHTwh/ngjNaGUkxRDfd2gTi3+C7foh9bk1eeXZn5wiBmI+ihAxClqqi5O8mVjQ==
X-Gm-Gg: AZFdTZfMcU67hzUlyNYiZZ6hH8ttZIpWOIOyqQylJHFiLGjBUp4YzSujfMrfH5syNHc
	XHoQmEArIl14/9Ggtu4X8FLKk/JRWvXJzlTOE6XtLr4BgSxJ4B3vRk+b9/h5/uWAWjAWZiagaMs
	8L+nJ+OxgJP5+EnYeereCs9bowi6/IfDZb6+guR1lfxRqTdykK18Yl4Bc1SyzL/C8oEG4LSCABS
	I+O28RB0hDkUNPi5ofFv8p65CJDdzkV+k9vVq+3NlvjOH1am5QR9wuTWRpqbsQccCKAEjSDWh0w
	1AF/gIgXONVQB8bsAROVU9V445T547ZFeBPMo21YeS36l+57sNUf38jgBt5UB8Dl2BrXDVJSR/0
	YicXKx7U17Zjhm6vERqnxkW9zynVgAP6Gm2C00uWcBi/ggFF8I1ci1f7xw1l2CSjFPnwMQw==
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244332e0c.10.1797343269631;
        Tue, 15 Dec 2026 06:01:09 -0800 (PST)
X-Received: by 2002:a05:6122:513:b0:5f0:4f22:b3e7 with SMTP id 71dfb90a1353d-5f180224094mr4244231e0c.10.1797343268919;
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9f09adc8esm1009594f8f.21.2026.12.15.06.01.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:08 -0800 (PST)
Date: Tue, 15 Dec 2026 15:01:06 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Guillaume La Roque <glaroque@baylibre.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>, linux-pm@vger.kernel.org,
        linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Liming Xue <liming.xue@amlogic.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Message-ID: <ayFIIjUc-nseSFXz@mai.linaro.org>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
 <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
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
In-Reply-To: <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX7csumeWoOe5F
 SWVgDOhOxdQ+flAOcCRNd/MKkzw8okiEoWZkfNVNW2ZZIfnNahDhJYh42I9MzZzzljfvemseYjj
 9GVP56uLJHLz7Tw7pAykIRN4xUYL+GY=
X-Proofpoint-GUID: _7MhMu2rHZaNTAvtrrXz8bqQ_XPUiDQO
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b214826 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=BY5PBP3jAAAA:8
 a=av3bsWqm2hqw359KhfEA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXwGNu5oUtNh0G
 1UVjGQ1HJK5pu8GLCyRTk9JF2bVPIS5D3wCQl6yubXEpeB5uBgtK52Qc1+VJRzUugilt7BKuCfX
 BYpggCEcOPEY2Q7FbSEK1oxXmCT/Any3zVe5evbxzxSWBPNv1HlUaTURzmITeiwI6mF6OrQfYge
 xtFmHD17NjwODvJg+yKYe6OQA5Ow2eCnUfE1kRMqvMWDUMSrNmu1AdrGv3X5owt0cH1fP71sWcL
 wVPCiwYpxCs/yPPCMdt+aPg66dfN0W0elInpif1gyQM4TnNvnHl6Askfc8+U9HACYzwm/8T41qY
 JEvTWTZJmIge1lu6jhPOceD4u4HUELD9TzO6Szl0SEuwy+UbwgW5vCtc0z0wKepQifGF87fZuhL
 7H86+LfshYMezNHuN3rWCrBw1ZkYGW7rfHyYCfso+1KrJH4cCeepTAzatLpoFpANCH+olhZwwrX
 xA4B4elenY3dwXTC/GA==
X-Proofpoint-ORIG-GUID: _7MhMu2rHZaNTAvtrrXz8bqQ_XPUiDQO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

On Tue, Dec 15, 2026 at 02:33:23AM +0000, Xianwei Zhao wrote:
> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> thermal binding.
> 
> C3 follows the same thermal data access method as T7, allowing it to reuse
> the existing driver implementation without additional driver changes.
> 
> Co-developed-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---

Applied, thanks
