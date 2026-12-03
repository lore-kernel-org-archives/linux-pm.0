Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304582;
	b=Cs6S1Im97QUM7u/420Sa2QfQIA92nqgrtBtEfD9JinQoqJpC9xGsOe9P1ty98FjXYcRn
	 IXCsZGVJeOFaY8DbEC2yYermuDQfboGi3DHY+9bxdabyXqh39m+znyjf1KDkum9YmA+EJ
	 BrUT3zTde9FOXFnYeTL9bYgHSNnKtSe0F4P4sCNeebSaItdmIFQ1zosFNVNNfOioQqpR7
	 edxN0DfErXX3hjdjTi1NZydJIf4yg1CbBMghhoKDO0bOL2d4PeYCMpXIMbekmFAdGffVo
	 JKOSpYSw/e9MHaWvEyxjlDhadRk66viZlSwb8T1fClNNOVkCt7lH3XzWU6yRzGV+iJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
	b=XHzgtpWI7SVpuP5rFEfErKa1ImGa2XzdlhErjq+01owiuxEQeRuMN8CFUhPxvlrt7CoI
	 s0AAMjv+AIsoG7moVddPQjxXajBL6jFY1zauDb7DybQhUTNANmFDKoDeXeRm4ShxmwdAh
	 nktPEWPk/CZ+407wtxsSnCvWPs9KpyA73nSlCWItMgHJypgEhWbbAVpVI7+feJTGJ/svs
	 OUfT333W1OlGkvVcVflcv2weVZ5pC782ki+tv7Tff8gTlO7ASsHa4oB4msbnpBezACQBD
	 ZkfX6nIN/q/4lCjDt0fJ5W4tRw7He/+JEzyTjWqwJjH4iQOPtsNahuFsaPBqmqTbRMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oCCqpq0Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f/vDmpik";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF2ED606A32F
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 13:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF2ED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oCCqpq0Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f/vDmpik
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DG5Rm3103001
	for <linux-pm@vger.kernel.org>; Thu, 3 Dec 2026 13:29:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=; b=oCCqpq0QsGz3xKua
	q/SxhGY1v2A1xirEsfFsVmI4FW/P+nNZXqm5IURshGwZ7IuQxfI6aZKs7hF3Apjr
	Gf60+1D32FwzoxZeCo0JRS12iTfuwP303tuLQRTjT+9CWfLkZOOSturpa32X3KJV
	06jzmdYnzU/su+HSb1DNiU+RBOMo3Okh5sfo0pv/tkjlcnjpLLpXMIvHN/cvwwea
	J8azB+/O6LEB5elHBJzr2GVq1MK94/jnG4FSBSVarS75qWL/LPetLqy+2xclNkZw
	oqw+ZJwIUrM9+d9frMGdNHUK14kVWjZ9tqdVIiojykx+CuVh5WxpdSmRUWRhPQhe
	S78wgQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28ga027-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 13:29:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94965dfec53so159587585a.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 05:29:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304580; x=1796909380; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=f/vDmpik4K95/eIdHzs3x7S5jFMhL+dUfI68YbI3k9ka5feQWc1a6A87INendA6pKD
         OUZ6Jb3wLVbBD53T8CHWnnripANS65it3ZLLTivVx/xtEl5gc3bm+N3GDku2L2BTSnB8
         jkyPpmmia23lMOMByIipupliKxTpTROnoHF83IBSH1swlLRzEFnVuxiEN1BekPT+YlaZ
         WabLGrgxXmDFDevtD22w/9+1HmlASeMo2yWZ9lKoaZI0PIJm2AL4ZYOq2UBQxIUMl4GA
         F/x0EEf9hr3i2mqoP89svcKZh7wS4UX6izHLcwKM95G/nPXH3aOh31QTV3e/WsaSb2Kt
         ze2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304580; x=1796909380;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8xROse1+O0OQd3G1feZuHMJSQ5IxdBqsp+fp1/EDHM=;
        b=zJKug+0VYBopkuf+6tq/sRId1kbmmYkOlQxLKJcoPQYqw/hhwg257G7tYkHJfWWAY5
         bsHHjWScz4HmUTYBkDGnR4vp2/bJLh2rIKoQujbMdOCQ22ezUfZ5q9Lp2gosK70YSroQ
         3m0OiiynfpH03GkWAW3j2NpA+vnKybOdAIlRpf6SmWoKqwyWNv52yuknkWhCZM1oRCMq
         UYuNQTLB7KxO4rrBNlb5CaPji/TT01CxXwMVQtn0aWqEw3m87QRX9j0/YOJ8uaCl/Bok
         /Qf2dj3J90rVSIaYswNNJxA5GbO4n/yDav1OU3DSPNxzO0bsi4gnCHk4wUqfAFV9YTDI
         aecA==
X-Forwarded-Encrypted: i=1; AL+hErFHG+vliSi4uHr69T+SabaQW3iuP53LgaceFzkEW08Aj6BZoJ9nqrYZO1k08vw59D6+6WWbHEEJwA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+0X7WNCInqGDfUpG5aOIVASkQXitl4QVxRDQMbXEs33Ykis0ux
	Mt3bbzE0doXJaXTd284lx4TLR4BpMsXlXi23B8gltPWIyO0dgCIXMfdfAms/kF4v/ESyMjiu/0Q
	Ye8cqityO/Dgkljjrc5QyRfVXWLAVlRTUcLlrwYLObo7HEj243kUmZd80gO9L8g==
X-Gm-Gg: AZFdTZcmTW0YhjdJ/sPfrnWZaT6WtayKyX6wGxORo9pHWiK8UqB/y3aE6aXAM+EQ6Oc
	zaoc5R4oYXC/GICAvmFe1QNjaoPxaZR8vn0OzzOhcb+Wxe2h+/OlY4ZqrFex4NZFkeQdUG+Z3zg
	S3VAPlaGLeAl3tOeGUV1hX/GfE1+7T/D3Tgh0q0twP4JEAV5fGzKbELtCda/RF//HhGxPHOIH4z
	nga4cDidEPOei12v/qj7bzEEGRWrsX2yTN4Mv7z2bYdq+CD7RNgL6VNt6xUezlxJKeJlJz5Lsp4
	wlNBVQiZBXWKj/nfrLFlxdlFYvHZgoG7mDRcHCYcjeJCMTMEVQsFp/X4pK9PgfUB8zzEvORe3eM
	0/oaDhFmWNhSmvDq9bpvASjvMn+ULzf1GVZ9Lim3eLwhK8XPBD1xxyJqeTGhaUX07rYT7jQ==
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32738785a.1.1796304580173;
        Thu, 03 Dec 2026 05:29:40 -0800 (PST)
X-Received: by 2002:a05:620a:6d03:b0:94a:7c46:8103 with SMTP id af79cd13be357-94a7c46813amr32732885a.1.1796304579675;
        Thu, 03 Dec 2026 05:29:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35ca6sm17621720a12.4.2026.12.03.05.29.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:38 -0800 (PST)
Message-ID: <618c165b-4086-4ab6-b5d4-22a6ed080bd9@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:36 +0100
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
Subject: Re: [PATCH v27 09/10] arm64: dts: qcom: Add psci reboot-modes for
 monaco boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-9-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bYe6PWyvVDGIMPl_wiGcMI2OYyJMrJ7v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX/dkZTbdaGz+A
 6tOwuklaiWg6XBmRpc6uTK4avnBhPqvadhaSTOMQDTfMIkJm9A6Tf3crn5ULjOPmsdrE5+2qAdL
 ke8dAvNA/w9etA0XulrGuHdmMDqqArEi5AcQAQYoY5OJE0WYbT3N98BvqXhxRmFlef1HHlMNRNh
 EMVc14x+fMbHEsEcphY910YOdSvbtOGlApcifppLrYmamv6ep2TrcDGoa85o2d7uPpq43HIPo70
 rfXnJsqoMqdTZLVXFMasAs/xVKNyKtUXltWfnje4fpqgCaV9Nr+BFCcaMdaqtOUYBMhuJ52nvIz
 SZHRclesjTtDrDNsX8UolPmh+dYgBWwoLkJJ1Em66gPzkBaZZe4ftCVpcAZ/2Wgrqstfcs/iPIv
 bH3omBMXYXB3sXY03wOkoiCKYxmLB1yE5hVv1ylw45xVkiSx/tMX9lohFE00pE+iLk3CxdEIGrs
 o7mWGwhElq5r6oGydkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX6TAtS4e8uNp1
 +Lwhfs0DQwXNnKXMosKBMYt8Eler28O2fMJofsY0vH8VHbuPbiAGLUOUTxUWDoBkMM9pNnOCijW
 mO8S5PBduEMs7nsTwO5t+r5XihEXBh0=
X-Proofpoint-GUID: bYe6PWyvVDGIMPl_wiGcMI2OYyJMrJ7v
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b116ec5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for monaco-evk and
> qcs8300-ride for use by the psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via
>   the Firehose protocol.
> 
> Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
