Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898720;
	b=gdHWpV6J1cU7L7Gpwf/7h14wpaaJlS4tOW0L+by54pa3okZmEliyUUDZBlEh+4mknjPk
	 v1VeeMIKxxr1nJ/OWKoFzEwBWSeuX4DMWVzwgbFQuKliL9KofCNpXrJG1t8hqtrvDZKWk
	 0EIqeVri/7nLZAJ5cKlHjwEdZ4RsggGMo1GUK6qXj0ILR3/LfcvjNUfi8eHNfPdWmYYHk
	 2ElXGYvbkmJu2TWCJSo0ImySfuNCtipuBBPZJ1y/ONG8PW1RbwYQOdOrSu3CREKBZ3ajO
	 zqefby03bHbvKdXzx3TWLBd3wSQUaxu2T4jjIJqte8Ft+fSo23ZRWph06pbx3gKd0YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
	b=ohZs6/5CVYidWLl9VyBpuHSSwNSqhtvbkxUH9AOlO1zM3TBZ5a3sW8ePAXoLEj0ESSwi
	 xUNpQdpKyf0zaBxj/1Zp86KA7/eFTkPbpuGuHuTyjC32m9JJjZcFUVsswXZJ7agE+yWFH
	 Yqg+LpptOFyzZ1HHHMLyY2eYmRKpu8YWckatiE2OdgwUwiDWs6utDrfPFxNrO8FpLnTj4
	 fPhrx2pobc76mcA0AyMdwJEeH8lCjEuFIj7ow3RrzyptrD2xZU58IW2F/h3olUdhooJgY
	 v3askTmk/A35XdV86DHpRbOAhVPGBmIN/YLIdEeMVoMgepMZaN1wxKVJOCVhFaQEwNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Su2IKbB5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4lnKRYc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D4C5606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4C5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Su2IKbB5;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4lnKRYc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA8Amj6513198
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:31:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X5byt3vClgKo3Uo18++kZjxh
	n5Scvy53mdDxbW/Irt4=; b=Su2IKbB5La4vO0Adb5yFcBT5N+L7+n7OL6rBvoGF
	0My1PwT5dNyy4i31aKX8hwRMgqNOchqO9rtgy1aZC7r8C3ZOdz8p4raZiq41XaW5
	yDKYWJsJxf6EsD91ZmzLCkj+Q5i3ZigS+52haWfSOObR4xtVmDhTD31z8VgBEK8z
	o7cEF7naGpyiY3Xd468aFTjR7c2gsxV+kAOUHYe/ifR+6MeTCUF1pQ1585MRaYWM
	bKyqefiM+jsnw/g9ZXRjdeKpuoJFJzk2T8uof2In18XvLdh1FnMFgle6Ym0WD+GH
	uvjFwnbl5/4ramvqUW3JFc6mJ0WgLFvJjfiXnTYzxBhW2Q==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k3b4x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:31:59 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a103a1c9caso230894241.0
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 02:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796898718; x=1797503518; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=J4lnKRYciJTRdLyvoqhZZ5EmlNaXAGYQvL9AfktB1yegeUwvo/6cEDLaO6YKWKE5bU
         NoM+dloxII4qLB4wo1iP1DsuUtIY1QhKKbIkxIkiWcI9Z9zJAmP1hHjlhEE7NmZ9vfJe
         iTVybN2w1IUZA9ulcufLYt442SzbrrtagBn47NjPn47LyUKdu8kDVqp60VXNxwmU77UK
         br3hTBDC+YQrpPtf9X/LXsaJxp4auK1sqbgs/EabF7AqOu7AzBnd5+ZFgHDUER3Y6Qzw
         dueS+NagA5yPpBobVsbStFcfyd8vDCORkakNL1CG4Ov9qA5XNkToDvMDXv5M3Xoxr4ml
         T4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796898718; x=1797503518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5byt3vClgKo3Uo18++kZjxhn5Scvy53mdDxbW/Irt4=;
        b=XPcXHIgYYv/EfAUkfVQ4TYBNaOLDk3qQV5TNKFEq7Ism5MrXAgphc2i6d2mlS5KleH
         VyJ295bP5OX55DpMV1N+6sJs2tQToRkzQXIjEzjsY7D1cHRYPq50sKI1Sdu0r/SaX5I7
         9SAARuEGS2KB7fhGH+1LKrU3dUMQ1PcWUmoxc3xSO/IB48m60urFwdPHvFtwmCV27Boz
         lc/+/KiRBFlA51RAcrNvltns4tsuOIDocpP5x9HIBaTJ6STRM0jhfcc88XZ6GnD4BF0r
         hO+ALHasw0p7kpzs6xvOUvW1Yh85rgZ1ApomqK72nmq2e2LI3rTIQQ6YRZ3o+rm+D6WE
         xSfg==
X-Forwarded-Encrypted: i=1; AL+hErE/kg1VHeF1XQK7BUnrLv/wzNYOsnQznf70fdgsuUFv9Ft+UuODd0voe+i9knsabJefFZ+9n/BE3g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHxagrc0GuMGqqTEOpAu+iK7Nwo00D4nFwGJhVJDL4Ai49Es7p2
	MxpZROvmBWCBYlRvx6nyC8rajIxiKKGFx0sWsmkvhswZdWUOW5mg3yT0mLa9O8Ou1zADv1FN7rH
	44j6ycRkrD2aG4rMObDhba/fuYGItUF4fB1WIdq1SWh2PgSm88B4dSbOKJDcT5Q==
X-Gm-Gg: AZFdTZd47uvD2mlP1IEfvg6o6Nv+5GhUnHvNeEHwFsbCljhC0NVJgageYjEMKLieBkl
	u9TY5SuDj6fCuQHokRv7FHJNalDzQCeMCuGB1erz8JBG/h364rTWhFPQ1Zlut2EpTvS2WKZ8d9J
	tZz3vp2GMk1mX2YB8S5GGcAJa2TWY7Gj23JHxZzFACmEN3+vHDguh8vR7N5KkcitOdhxK7zkwIr
	Lk0EEcK7nYuKJrzT1gH4WeatweIkFwQaU+gAwTv270+Hw0sIr938HhylUfZ8DNxV3WY+xuub7UI
	ZqRtVIUTZovXJXU4wBusSEL0YZqzMREu0bdWV6gSBTGdo7WHAJakcr+Kv8XZMw8VS+Fz64XRtmb
	zUiesNEK3QfioKkW7gVuYQQctE1IB/1rJ4gPJDjhLcKGrXCKWXNzjGUAr1X/k0rGeuaTGNw==
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634297137.4.1796898718451;
        Thu, 10 Dec 2026 02:31:58 -0800 (PST)
X-Received: by 2002:a05:6102:6f09:b0:7db:1ccc:42dd with SMTP id ada2fe7eead31-7db48ac8f5amr2634273137.4.1796898717919;
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:7d20:e20f:a77f:4ef7])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm12439048f8f.40.2026.12.10.02.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:31:57 -0800 (PST)
Date: Thu, 10 Dec 2026 11:31:55 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
        Pengfei Li <pengfei.li_1@nxp.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 10/10] thermal/drivers/imx91: Use
 pm_runtime_resume_and_get() in imx91_tmu_change_mode()
Message-ID: <axp_mymRyrg1-cyN@mai.linaro.org>
References: <20261203195529.3063246-1-lee@kernel.org>
 <20261203195529.3063246-11-lee@kernel.org>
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
In-Reply-To: <20261203195529.3063246-11-lee@kernel.org>
X-Proofpoint-GUID: m-IGChQmg_PRAkuRfncV_irenLliKGMa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX7U8/r9aDKruL
 XKeAFuw2tLJcSLyII4A3K55bIkVHj0kAMyv2rXi0wHNhki8lXpKzM92XCpw88WaWIggoIY7s8HA
 Fl8yZ94t2VpkT55eNVygJgJZM5YoOEo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MSBTYWx0ZWRfX0fDQ51CGVB/7
 qEpFMfEcOFQH46VgYKAzJM0tAonhmnrlZ7QieAqTjV25JlhQ9ntUXKT5Z5bJzu83ybj7iL9t2ff
 HLoR8JUSU8Zodjsq2fT0j4I9LKlnGy5vsw/3pcCmBQOH9K1lEUBrs/qooUmVVR4cdWIg05QOnzG
 qDDxA0JnlcdsMNOUtujKC3lZ7xYCyF5/MzxtuwzHVbXzZ3bZWEn9sXur/wvEuh4q/aHtt6DJoWR
 5zbpyZfyY11jbViXHEt/N6D0iCKFwD0GsohntjxDo2qKNdNo2w9+0yj+o4QZQURVWufLYYzyZ9X
 AuItwthBy8vtv3mBmJFxMmZCBXi8YFL4zwNFNoBSXhspmWyxE4d1nyrfyhANQX+LB2bsQIAWoJH
 FGcxhm1Q5fVSyHQUfkLsQj80xIsm31R4Rmtvs3hUnfAZLX1pk5n1lA/J+fm2cGBNmYSANmwD4NC
 Xdizpm6ackIhhftzDVw==
X-Proofpoint-ORIG-GUID: m-IGChQmg_PRAkuRfncV_irenLliKGMa
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a7f9f cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=NXT0im3LJDLon-yWyvUA:9 a=CjuIK1q_8ugA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100041

On Thu, Dec 03, 2026 at 07:54:21PM +0000, Lee Jones wrote:
> When enabling the thermal zone, imx91_tmu_change_mode() calls
> asynchronous pm_runtime_get() and immediately writes TMU control
> registers before the device has resumed and enabled its clock.  On
> error, it also returns without dropping the incremented runtime PM
> usage count.
> 
> Use synchronous pm_runtime_resume_and_get() instead.
> 
> Fixes: c411d8bf0699 ("thermal/drivers/imx91: Add support for i.MX91 thermal monitoring unit")
> Closes: https://sashiko.dev/#/bug/linux-c0418783-a24c-4ee1-a794-72b47eb4dfce
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Applied, thanks
