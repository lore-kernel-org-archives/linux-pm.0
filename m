Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647803;
	b=NGUEwrfvyApkiNgNB0DRGHACKFof0maxWTAwcJ9R8Z63JXoFGoVOWowDF26crTWcYGNk
	 O7PL7EWLC/Bin3U+TL+/R10UjT5111g94urb1QAsaabm0Er+gMD63FVYmEFpe8SHwnzQj
	 eU6TeWdCRqHHpdT3ah4Yfj1yDb0JBqtzuJAXgU96iddpZY/geD80MjAuyFgQzTLXCFx0q
	 9Xb/B6mTd/lEBZM8ma3DxzuMFnVZba1X7BIrDFNTMshoOrw31LwHayap3hJjNnxItwG9t
	 V+z5Mo3Ki3YRnHDrFfSKsXQBIqtBoy8sc8mwvkWAqgG0ToJWtwA9RnZXjKvPEb0XAlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
	b=jm/0pvr3R7yyOPzFWwZeWYn+B6IT38ZGGKS2idS8royW4QT/UFo6af+KhK84JK22Wajz
	 UbzhuDrl1cXX+IffkqzF15cUCqGIC1n2iuKw2TrzvURFJL4pkdqUUYvr78zfi1u1wx34W
	 f3szYDT2fGTWC0y4VlFTUFyO1Zlzp3+aaBbBwSp0FqJb6MtVdRggBRT5tXy6MZfL2aFVj
	 +uPY+1IxpUVmeR5qFEyIZWlGC+KOS24MTUylmUZZ/wBPtWY68++JH42qwigN2WZKMpuDG
	 YT329gFxSfnT3tw6DG6VdcL5IW/FbgrsEHz+r8u1wzXAJDN3/1cKrHz2P262g4cW4Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgPtDot6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPdTWcwM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6DF606A321
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 12:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6DF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IgPtDot6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPdTWcwM
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APx7L2875728
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 12:50:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=; b=IgPtDot6gvWQLPHp
	VcgUTo2KfcEkm3QJFSkZBTZiu6WMfSwjjUSbqL7TRLTpgnKj3zPD9S4wFJ1W4UlE
	zARNT0At6vmNceQteLXsB/kZGxcHGA3VoVoAZSS11uayvO1isbQyJXqopVxD70tE
	IDxwsKSJ6Wx8IgUPQxqRXFOBfae0JqHt/v6UEW4XAlBBx4qlDtjomSKskYbz93OO
	UPC1ANKx0EKyRDnJnNbOBgvHjsz3Yp43gunVZYnfVWaUFuCEF2lez3rJx1CQb5aH
	i3jPW7asZp9x2j6IFDaZyokC1qU6HUjnFhZ4oT7A1iBbn2QUBcFG1hQLngK0wM4y
	VETHzQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8rk6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 12:50:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53630cded29so5916791cf.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 04:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647800; x=1797252600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
        b=kPdTWcwMjPiLHwmWHCOYxf1JeWxCGxaKXUizhLKtz5UHK9Y5eq2kuMCm18Hf85HdEW
         Sc7wrhzCgkzp6imT+3D2PVy6mA+HSZ6YfedIuACFLU1Z7fqrbCaMmY0CdINS/t3TxBIJ
         ll5EBxFz3n5z7cuaDk7Tu71MG+T23LGwXFlDhdyvF5uZBZFHDKWu0OHqO1IvIga6dnYM
         AL/RecGaaF6g5CkztN/O0lgGvrZBrwW8kkydpuwp3UOokoPHg5ijxTw5fWCZsEjQoN1/
         kJp4AYggvP3HpaB4kq1ASagHyXZ7qJdhQMPxvxJ7SNQ4I5lOVFY9t/Tti6q9ovwpZ41t
         3/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647800; x=1797252600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ReepMKAvnU8yZu22bIWYJQrULUeWr1poPvEZ0Tz0ECY=;
        b=TBMWXR3/iX21Ihq6bcvog7u22TZydyV8CkJrJi0Coa5OHsKGeqiL6jJ48LffXIiCud
         NCKfE0tywBWWcasWZ7kgNCXSEsJ5owK0p7oPTQxigRH4uXycS7EDw24+eFlXQC7cDeOJ
         KZiRu5EvrpscwCOSBSLb+LaKRSF9VUxUtPzaFRlaU6yZWJLmCLmcQFeaCEEYE2+Mb0bx
         U2g52p3Gb0L89lLpPy42DsPx+GKBdUp9J+yB8cGAB4PVpUwpZYNNGbp6ALHGrpQpBGBf
         Oo2N5VpvRF+/KInyis6FNcrhkKdgUUXXWYp8miUzgD8OryJd0tXF6PoL36bdAy2UK3bz
         xxag==
X-Forwarded-Encrypted: i=1; AL+hErG0qHMZU/1BK78TOHFYV0GgH28RaE5EX4eHHH7hFBw5sZpYYGyNm4Iim8bfQ3RypFN9+MBGyZvUig==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gaiw12ABsemtTnt5O+Q94dTBlOl8BGziXZQp8Ec9/oa4nBW/C
	eb7LAKzqrEsrf1Bw+i7shyyiCuFDEW+cwgXa/0D50uUH/GEaLP26u5COav+uidgi7Nm3XILD0Ls
	1gpHKU5MIheRsQJt402VO2KvINhtnFeInv6aiqmJAitGgp1yMuKCDd9/NsFm4uQ==
X-Gm-Gg: AZFdTZdza/Knr5yqXeTjJCNvtD9uW0jcrGZM0GVFeH9A8jkVmHQcWcuOMA1EpZWjj7a
	7pvs55TX6W0YWAYmKJScCyl2GMnkC3XbtzuwpBNnFUxUVRY/RWo4gEuittiHtkjD6VmqQCfp9uD
	CVZYxR7zQmeM/OyKgauyOBEDp6ONkqYy+q8oCyyoZsiXVj+9IO2UGKyi8HWDNm1hmtQeIFcPH7p
	nbV6ikK23e85DtvHHLRa7pQTQR2WZAvrGBC9T7dObg1pbn1Ml0y4DgB5ssYT6xZIJh1PWHGYhlt
	hnorwwui2EjA9yg4qxfG4632RFDlHoqBID61wnAyD9jLbPvDi/IReh5qpr1p5dabMJlOR8oM1iw
	pEkQssg19oFJIkDUixnpg9zZjJoZ2IyoNoTOHEMuqNhkWmY2o8m1ycLY5ewfIPnQiQHPSDA==
X-Received: by 2002:a05:622a:a6db:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e4601ae43mr137500981cf.2.1796647800308;
        Mon, 07 Dec 2026 04:50:00 -0800 (PST)
X-Received: by 2002:a05:622a:a6db:b0:55b:aadd:32bd with SMTP id d75a77b69052e-55e4601ae43mr137500571cf.2.1796647799904;
        Mon, 07 Dec 2026 04:49:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.49.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:59 -0800 (PST)
Message-ID: <4f5f5a29-31d1-487d-b5a7-b91e4a6e3402@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:49:54 +0100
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
Subject: Re: [PATCH v28 09/10] arm64: dts: qcom: Add psci reboot-modes for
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-9-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-9-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfX+ghO7pgoGiKv
 S9gE1omzcjOm2r7VRCvu5Y2CHEaMzzuxK0zNIZCU91h7kzjv/1DCy+KYhfpVOQKg5nexRMPDgfJ
 YW2BxHrJEY6jqHlYzeWNTBv9Z4NIYig=
X-Proofpoint-ORIG-GUID: MxvmkNSj_L0chlV3xXCRsAo5LdN1IOQ8
X-Proofpoint-GUID: MxvmkNSj_L0chlV3xXCRsAo5LdN1IOQ8
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16ab79 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=4wuITOyn1pdjjq_Hru4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXxAcNVb0rvENs
 8QBBMGw6sS1uyWKeVkVVNy3ep6uy4faTQOdxWPbDqV4atvzetrJphGMaDqgsG0gx03zpcqZ1CBr
 fB3MpN+AvEe8Ifern70XC9361BoMQ8ywp0FafP/cydVOS92zm2v0d1XcFHzKwmSwtpthS1naXRX
 BTcvazLWIxLewCrCPzWG9cskFhAX95XoMxOgLmT91ioknhWoxNg8FgMKWpCXReU/ablkCaAavCJ
 M/fiL4WKPh22N0MJpZhb5P6lv6ZzHqvlSaV/5x6yP5i+gbs76ibAFfMWoVI6aS3mUI4hQh9kkAD
 HiqNKZslvMerTy9V2xD6PcM1ZSqDho1ml86gy1FhtIybefxfk5/W47r61Us8b8mi1/f0ogo6GxE
 Q69lE5lX2OwizEYmxoyt+N6MYz+KiAz0cuh/w3+PC0l6RIWARJ/T28KSDvRWe3qJyWKF5gzKYkX
 ZGzXGgiQLGRN3lQxWGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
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
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
