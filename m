Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647793;
	b=qQdSS2X2lv5BmyeJtq8N4xtrUUpoEioOkqRIoZBlYyUR4E6rR7V/AbKddVbj+0Th6JMm
	 IZwViVrYL6ONzt5mJkhsVk4f0V43zaR7nsVH9N/5NI5Ln+DVWLwptUYpJlA33pLgELyPU
	 LD5sVwjo+l23IjU+5JBRST41KQoRl5PKTdHNWDrlqLyD4UpSZ1pT1zWD5YZZLbPBFDtCG
	 6jqHqTDrP7NSHkq4xGHPPM5eSyeuHTqwQYVLeYCLxL9nvrvsmWM9BdyjdJHpoKAOdw+bQ
	 7DWSAMHogLUcNKeThagtD5AK5sivvn8qTU5BXI06ynAM2kH+Ljqq+J9qrMCUG1RXTrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
	b=dvRmZu4+UDGzMixCjfbLRwh0fNXxnxGLCJ3G8VInedIFtKKFJu7nGr4r6N9ZEO/023d1
	 mANi0G5EJ3osxYIHq8dzyLlAg/j2cVKz1Rqab9EKPg9IlOq+UyH81xJ76jEopODGp5ktG
	 80uWILzkgUoclR+ea+WcQ3ynKJmnqLTXurHnv7pP61Zcz8x9qmf3bSjtMLT7aHPcxCW0J
	 8Nteft0nBsgOFb4vpvDirqbn/LB4BJQwr+23Lh81XqiMA9UHPSOSx+cGvQeTWQ2bGKIOk
	 U6Y+/wVw88O+IMjVEMd+1A3VZNUUhqNtK8/spGhMWhGKijUAdt0qA2Z/fGIiOAG09NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RveZ5ujZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i7U5qHE/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A5E606A32F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 12:49:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A5E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RveZ5ujZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i7U5qHE/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ9904162282
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 12:49:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=; b=RveZ5ujZdczMfKuh
	+klrCi//2VljpjMWjIlWOQkynvUIoUFZuKIsMrAiDJ+/027YdUMVQzfneCJ4HgOx
	Bzi5DRZllvUNpC5yY6yo6KU33OFDM9CYk8obNviwHr9B7L0iD2DyvzyoF7m1Qmfu
	DMWjaVO4XicKF00x/0mPbaJBBZMaB/FKeCVNC6BQF1W+SCXgMXEz+q8aJoPjU703
	LN6iB/r+ynfsCNaE0ctK3KcG0Qw3PZuBauPbS7vFi5J7tlr/aH5TfhBN3s1Zci3V
	jOMXyayg0oGl6Pug71KqKye/IuLfwb39PWKmyC2qr/JQzl2WbwVq+v7Z4Zw7E4mw
	f35S9A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt0phg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 12:49:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so7658061cf.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 04:49:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796647791; x=1797252591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=i7U5qHE/kAwJDZu/Vtt801yIibayGveVWcJG1Qb1cuuRch3mSNHbSYG/dUqUy9aT28
         HHtXW/L8a9Grj9FlwLsTnqZbYKfCMiAupMhGPVcA/PHtjMZ4vIO5JU2xgKfcc6NdjqO3
         DMF2oSCFIykNlZGrT1D6cWjOUbs/Hi/nIYFf2w8Lmqe+8Ye5s0vFA3zc9qg0TUKVApki
         CZYy93ijBJDx5er8Yt82ZQyzpsSCljq2BW6oI3clb6f8he1Gus1t1URCNQkm2Uza9ecm
         KZjcojV7u8Br8j3UkfeLMvM+QMLNJ2D6Skh8Fy9Mr+Krq7Ry6ba2Vn1mUYnqYgwMrJW+
         V/Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647791; x=1797252591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5R71oWFqvSwTmlUHFCrXNbmpmPUezNhJuBSwY/ryGo=;
        b=hl43h1poIJ+xdDJFYjVNva30NonFbGlKSKQpb4UusZiN0mn8mQEOVphWIJGT29LmrZ
         bQZOl5qZnjXFkhzMvmpqkJczMjJzt/1e5SG8SpIeuTZmwTKZKVduseg8drqmI9e3F799
         mVe2Gv17+TbPIk7EvysikY5EXLsOTE82EmpwRXCrCQ2T8algEpcC6pZ6cRRLH1wavzX1
         p8KkaPkxvlNuPKHygkyY6OGtDVLLsiOi8/VLN2W1804otRNjkwJEeJzmHR9xRxEuIV8J
         xZwbM3T8Uy+wLNZI9ze+e6V8DahqpMlM32Gk3b4rXc/Aa3bQvY2g5RO3OZUpXQzmpt2T
         qqQQ==
X-Forwarded-Encrypted: i=1; AL+hErHCPzwXu+NLMF2B5t5gR2elmfsFkrVdBqPpWv7KTI/IyIS4Eali8i9IpE9rP+c8xBqKyzWRhYJYUw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pdd1y1Q4UPH4vhGSwzxNCrGcqnEh8e+oLMyyhd3xt0kRN+Di2
	0dgDhJUVp4MKmEi2SdK9nPZe0oCxiKdmw1a20jbJt1G5KRGmbbrvqs4Z3LeYzDfch8CxZsk29z4
	xcHFe234oZ47TMtZB9WfZGzwO0AeeI9fCaKlTglDZavxFI0WEkTXDLsB70awZ0g==
X-Gm-Gg: AZFdTZfZKBKj03ccnUVvoq7RSiq9vL3oCZ3tEACDOq0ewMoRtmn8GZh73nGx2clVhEr
	0b6f2HxxwTnm+Z+iNxtdugI6MJuwKVK4j/8plMoWIG38n0dnErEBasXMwE7gP8jK1b+2o6Kp6ga
	FyHhIbDpDPTEHM3mhU5aEpvMkZ/KBz39X09fi4LYIhHknlxseq8T7ioZbMPrGdj2xxc7exgxEzS
	1hYT2lh6sSXPb8YC+vh4Dy3W/oJ4bw7R6bvjQPtIyfjm9S/j4Lz8RkE5HOQ72OwvmGJCpU9kYtY
	g5J18Q9q+QZrtHGkc4SJKqEys2hzehhgwkT2UNiVLZqf1QP5506nm8aC2KwDiG/t/lhyqklBM+b
	GJQLFqme+ch5g7qFZXak0UgtknLvzRG57MhGuYS67A14TtjJ+NffrThb80aRMm0MjBvc8nA==
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123371721cf.0.1796647791061;
        Mon, 07 Dec 2026 04:49:51 -0800 (PST)
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr123371531cf.0.1796647790659;
        Mon, 07 Dec 2026 04:49:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b380adasm421372466b.15.2026.12.07.04.49.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:49:49 -0800 (PST)
Message-ID: <41651753-9fbd-4559-ab1f-ef7bf130e2be@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:49:46 +0100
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
Subject: Re: [PATCH v28 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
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
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261127-arm-psci-system_reset2-vendor-reboots-v28-0-da05a33b08d8@oss.qualcomm.com>
 <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-arm-psci-system_reset2-vendor-reboots-v28-10-da05a33b08d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXzdJREDVuf3Yz
 Q/CUqeloMDw6Cogepbl9lnFsNvi3k+4XcJAa/FIL5CxVHRv4NMMJHmRreGdtMgGrlz0T9Ov0E5r
 cWZmyvAGsKd9IV6v1XCXX8du9IetC1I=
X-Proofpoint-GUID: T7LdTW6AJQoB3BUCMCfAgrPKZX_SZkB_
X-Proofpoint-ORIG-GUID: T7LdTW6AJQoB3BUCMCfAgrPKZX_SZkB_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MCBTYWx0ZWRfXxjjlVhVv5QyT
 HbwuPvERz0f/ZUcpPbuWIFUcfLj/Pv98YZnwpSDz7hMnbQiQEbwHWH5D2MgvDLUI9/XnHvPwkpi
 JjIZbOKQtwCpYdTBim2Ic+jI3nlq5rziC9Feei3w/tA/I9t7O7zKLXeEJFk9qYpKHqPH1Fv1VPe
 wY39eYe+IyEB3fSW+xJsov3uR9G+tIugQ65+/sze7YDPGhqOLfcfWTOc+GRUQ3hKQDRC9DRFXEw
 o7hrS8mJXDFjlnrqdLLfVe5GJYjW4mUIZXBBCpIHAQGOnMMUvX0JLL/pjaDlpu9XXtPKIvzBCmd
 sbKAKClHJvoF1Qs0fLt3hvXsGPUU4e5514awdUc4dWSA2l/2aIvTvGubRTL7QWlY2tJAWRGdPcz
 lMhPYpxtLhvyNy7zhiyP6GT++oOeExurETIdKdqUBSqwJvjEUD1cuPGsfwUw+7GnrAyLUvIuFpF
 LLsDrSt5/wgSWnDJW1w==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16ab6f cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070040

On 11/27/26 3:27 PM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
