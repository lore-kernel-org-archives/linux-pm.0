Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436257;
	b=YyDzFS64kCKfxXLPrXF7UnX1Z3tb4Qmd/BKciwwh7D7X16wWwk/FiZG5j5+Dv7RC3XIj
	 L6E+dwm3412/g7KvjfbM4rgewcSWppJKyNO0V7Nt5awlP+i8kRzRumA61NmA30P+mhzY8
	 DJJE6A6QmwNTyv27OKv+kv421eStC2hdvQZN6obs74802uw4yKT0MBCjtWdgWiyc+lbBn
	 qh4C+nWpH3X8jrCRiOoOJhyz7VXoBx6mcX7FDj2DbdfYvXFE7bTAI8CgCPc39bkr+q0hq
	 2KYS3p+v2LiM4DHPh3Gj9TSwtis0ops6LVByEE1y+Q2i1KIgYDN9kKZyczsTnbQZgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
	b=IGxpS/M4mbQsGPreDkDvWVyJB7+IeC/+VADIUtwO32fnbfRmhB4+9YgrcjsMvtIJOEZw
	 Mw8Vlb7Lhjzt9Mb6Il4vRamIWub4Cdcj2ItLjXQsVDmFrA3cLcdhOwTnlcSDhmzjh3VIT
	 WAzOZd06QHd0ZCgk0EojgtotKLzaALA2Dm0EaggcubsawYR6f252THwquN8+Nr9q0czo/
	 K+XfzdO9VbZs8YFyxXJGAK0xSGsygPqqgFoA+JIeFQKdpVXyrIuH3APx8QklkoVw/PUMW
	 8uGAmR9VFGZkeHPhghgfaSFeBXw2izixclld/tzsZwtrDAV7WpqvT1oXdSqISBoR/Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXdOma1K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="fkvjiS/3";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC18606A33B
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC18606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CXdOma1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fkvjiS/3
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbfMP900149
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:50:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=; b=CXdOma1KJnLHfxuC
	paXroRTLU+ZL68qccG4xjT87nZshZlNPGuSdbpH/aWMy43GTzZF9/DluaxkBvSi/
	mrIP6HGSwpkfViiPTjukY03sZH+jIqgfJN2vFjfwIgAv2/Dc5WTKCRisOwyGzPrd
	/WqSmfvlBZnN932Ptqh7eshHw4bKWYKM6oeKoXQFV1N+WuE3FjqSPt6RP6ELpTpr
	vgIMT8u/9KFbGdviLX0Pxd62tWVtT+E2S072454kM4jUeBkiQVZsG8woWDIxk7PT
	V7X+kHzDge506vw4k1QtHxL4Aaj17xGFExtBog7/nUyxAb29rFjd3bbZcT1PezLS
	bE6uNQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1tjwf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:50:55 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1210f6638so183292e0c.0
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797436255; x=1798041055; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
        b=fkvjiS/3cXEXg7K8x95sX94pvn9IJjPzqIhKYvLljKPTZYfZaE6jVSOD4rP05cNNoN
         tJfL0Q6D8vJLvzllJpgDc6He3/TqlH0TFhMU+NojSfQBgobsT2lkP/zIM9WU4TSOgQFX
         488LNyqaI+QSQgCLzMWIi/j+fJ2ofuX5Q8uCcufE10kpAUUEHaUBWpVfe1/N/+SeMBhs
         2aQgDSIv2M4bQSWfjYEYHre1ttEF2JHqPuJJplOPXNBk2aIyqDaK2Mf0oLAeNumI2LSl
         2kT0HGgCxfHbbMljha/q8Rmjo37gfuvoDR67Dvp/y4Q8SRGDxLl4Tn/at6Jw2vuZCmZI
         qXzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436255; x=1798041055;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMZX2nxkrFx4KsWsYqcw7l3kHfj07zjZDtYL8PzS5hE=;
        b=WqX8vAMTQsxIh4vI5KcVMCu0kS74ZFIJS06cQpKOOkUY+3UgtQqRNqCZl3+2CGNmHd
         mh7/h9KEgyk8MNDvNuNUhW8jsFfj4YSxh+gIHWgvgyVcq2YMG5bAFPva8o2k6q8uPkkh
         subIoLwxtsljFxfnRk1ShlP6pDIA/t4iovaeuh01TDWM3CjgpV6xa/uzAk89AqdUT8u+
         9OKo4Ol/qsQT0ofJnxGrhViDkLk5Nnn525aRi/VsUcXjfaZA8NhlSVSI8XVLzLQx3Q1m
         u/Ae0954tnfUwEFTgD4GK3yeAcO+5+6uoEaI4GXGl4xwiDF+z6kklr2+Lzu/uRSGG1Qy
         3Mjw==
X-Forwarded-Encrypted: i=1; AL+hErErnmFFjKaTnmkYNkFxrO0GcxeZZJ+liQzu0ZJyg0OMRLRMpyb8luYa9HYva54d+EVIWbcJYgFGJg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFuahtqyYBc6ZTC4/yhFKsc5Hin51601My2q3Csfo2ZYKqNsPg5
	z0iKs9fdCY8aW2yTdOCywSBIW2MmhlldDBxAcIUVNA8HnewyypRu87OJDldiRFa4nTYrHIgdk6U
	H9UcoDsqc07Ajd/6zkCeOclB4j1iPeYQkz0BQMfzsvwrZPc0JaChl6zMiDpbtzQ==
X-Gm-Gg: AZFdTZduivQnw5OWVDG24hMNeXFk4MwXqkKiu5gNE0OdgJ40LPvxiujGX7qBaRsZZc6
	oQsXDfASWcCgmohbp5pLEO6s+TWH1hpbhZOAupvy5d4yMqTdeLSjBNzSp3m49HSLLpdJlNYuYzF
	r3vARf22oyre5n0msFwe2crBUjsjTZ746pz0/fup5hmKvCSYZN2FyHv8116jcOviusLAFNZVRhZ
	UDoo5LWEwZR2SwaPgvUR4vgvUzTyUnS4JQDq+UHalQdtEId4tncaBOhUbHq8yM/bUjwFyBTkzdT
	7LiMdARyC1seJ1grp25WxbOO1AW2fLT7bJLWDDJtv2RkBMWRFZtdL2QChxAGUM1MzFCD3/1yHIj
	YVWkCQxTGZ2b2tuiBiyYRkHBvx+c9txie52nuZl0Oxq8uAtbCYN6CKtu1ejX+eN9yhic/+4VvhY
	7bEV8u2A==
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1702651e0c.5.1797436255132;
        Wed, 16 Dec 2026 07:50:55 -0800 (PST)
X-Received: by 2002:ac5:cdb2:0:b0:5f0:3528:df2 with SMTP id 71dfb90a1353d-5f1ab6c0712mr1702620e0c.5.1797436254585;
        Wed, 16 Dec 2026 07:50:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae2f2sm92471266b.9.2026.12.16.07.50.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 07:50:53 -0800 (PST)
Message-ID: <95b99275-e63f-4bcc-9e40-c8680caf16f5@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:50:50 +0100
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
Subject: Re: [PATCH RFC 2/2] remoteproc: qcom: pas: Unbind the remote
 processors across hibernation
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
 <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX2DlG8mPfpdJ2
 375vmh2pZgZ6Yx9s5iKYVPL3HqZj67/oLWaVzrazZh29N/4ghxZGdLr1QrwoYmIyD+P+t1Um3v5
 koQZjBfrVgfycJA5dmoeSP17Sq7zin2jMYgSCf/qgT5ISJvNQFg6jtlOA7xvuYIx3k8iWx/IW1Y
 Gflwqj/U68E4pZxS7jjBfvNiRoe1ZdPkMbjqCvIdjVbCQIneshvULXqQla7pWip1LBeso7X/Jae
 GI/xCqwNEse4EKmOJCiGcWiRycpQOn3JPYPCtSq0VsmBpq8rV4mgCpWoM7EtqhZvjjhx6GVBZHH
 QtSfGwRuvg2DjHMyrereOTRKBCsGy9Z4vqMIn3zyfWzsfNPpcUsStRPAKc5D/ppsCNxlbw6hfb/
 wxFgm7QcLy2y+VmfMZ9z5dBEC6OCELEUnugeqjaopRGBzz0/eemnCH1/4AeMJATxPoC9K35Dqpr
 mCH/Di48YiSiHL3Ngng==
X-Proofpoint-ORIG-GUID: 4KWPXpdDBNlj4KLAVetUn3BHo-FSYm6O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MyBTYWx0ZWRfX3PYVMCgDCUlX
 4He8DdzaTuimbUSuN2kWqZtm18WrkQ13DmwOtM2Yt5goodmZXlcRn6/1a85vTlRxI4IEDQGafIB
 TNWwJ5iLVevZJnxU2gEOsgA9oj3/1sc=
X-Proofpoint-GUID: 4KWPXpdDBNlj4KLAVetUn3BHo-FSYm6O
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22b35f cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=-6JnGd8Gj8usJDHp5KEA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160063

On 12/7/26 5:17 PM, Abel Vesa wrote:
> A hibernation image is restored after a power cycle, by a kernel that
> may have started or attached to the remote processors itself. Neither
> the processors nor the shared memory, smp2p and GLINK state they use
> match what the image remembers, so the restored kernel cannot talk to
> them, and cannot stop them either:
> 
>   qcom_q6v5_pas d00000.remoteproc: fatal error received: xport_smem.c:709:Assertion 0 failed
> 
> Make sure a hibernation image holds no session with a remote processor.
> Before the image is created, and before the kernel that loads an image
> jumps into it, unbind the remote processors. The ones we attached to
> are detached from by the remove callback rather than stopped, once the
> devices depending on them are unbound, so that they keep running. Once
> the restored kernel runs again, or if the hibernation or restore fails,
> bind them again.
> 
> If a remote processor cannot be detached from, or the devices to bind
> again cannot be remembered, give up on the hibernation. A remote
> processor that probes while the others are unbound is not bound, it is
> probed again once the hibernation is over.
> 
> Unbinding rather than just stopping them matters for the devices that
> depend on what a remote processor provides. fw_devlink makes the
> remote processor the supplier of the consumers of nodes below it, like
> the LPASS macros using the clocks of the ADSP, as those nodes only get
> devices once the remote processor runs. Stopping the ADSP alone takes
> those clocks away from under the macros and resets the machine, while
> unbinding it unbinds the macros first and probes them again once it is
> bound again.
> 
> The kernel that loads the image must not have attached to a remote
> processor that it cannot restart, as that processor will not accept a
> new GLINK session afterwards. For the same reason, a hibernation that
> is given up on after the remote processors were unbound leaves such a
> processor unusable until the next boot.
> 
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> ---

The idea seems good, but as Sashiko points out this implementation
is a bit wobbly.. 

I'm wondering if we could """"simply"""" use PM ops here?

Konrad
