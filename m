Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925632;
	b=m+zUP61iU9yzRnmL8YUYy1sfFRif+K8vL7ZJvrcGYSPQ9Je4sA8mh8sKUGp8/MKWlIDd
	 yWptSbLN8OhvgQscMmCcf962bna6p08r8LABzPF9qtMraTTnsoTCSXSW84QHsqna43gaW
	 Z8NUv7sSzf+xQcV4VuIuy+IQHNY2fPB6UypFkYCRPSGkz3bnwhd9KB6RpGQ/5CZGGUlzT
	 1sFLJyO0mv+mQa0b0ssZhXi18BTysmh+t9UTFspwzuXTjm6mlvQjkJM7i8NcIZ8F6VHlZ
	 9l9uGmC/bRklgrRcArk1npParbJGNN8EP9MaMle4RL9CwPk5VBHpyiYsOQVp4wk0VxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925632;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
	b=gDkM3HrA5S/ygOyqtg6e3N3vlvvd5CiO3Zkp83jPGLudaqv8hxDUX4oAISfDPo/7eYsK
	 D7aE4WnNzQxubNZGN7TyJatfhSaPlLlaqPFR69+w/LR+QJomZYk4Mdy8XWizQUG4jxF7s
	 qcMcj6fRrgNA0CGCLCuPHO2UvB7EyNvnLc02xbaxGj1x/FyHEbaQole9KxMx/14USAnPp
	 1v+0WzF6pBdSFAK6MpeuvcyWF0EWs9lAEHjevb95z+DoYYm/gOcJHZR7mZupLH6Rkgpj3
	 XWmjzgUIPp9981Sbind095DogUvb+5wq7OLliq+4Rmw2jl6/L8ILVeKR+qXCErQGA3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jixWteGM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvY9CnB5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BAB606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65BAB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jixWteGM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvY9CnB5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAEWtPs3228260
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=; b=jixWteGMkZx9gSZe
	jxqbmHoKiFue7EHnxx0Mtb41c+HCDY2DCYgfWcCcEaJFr+2lPZk8tL+oyHFxvvHl
	kn6/ErOIr3qzyJsJSVQVw20CF5oSohdskdQl6vjfh7XvAO4ToCUrIwsOo+YjZF/p
	NjYxHEVK0MPMH3oHg38USc71ffvggvu0mbd+7s2SW96ASiSG2Dlmh+IfIZDq3UI/
	7nkrjfBjgN3VQ1ijrkPZvXPoITzAQCf8MTpSPaSBEvsbC/nCF8iC0vjxJKasfG0M
	MgSkiAG1yTZSs0d+bFSQVaZHSj6HL9QANw7sz9w1hdR4AEheSRYHgoy0CKJN3lEa
	4KgXkg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwxg97g5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:31 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso15819115ad.1
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925630; cv=none;
        d=google.com; s=arc-20260327;
        b=MLhBZDPFEZ78vOnXqMzkYhBy7ti7pAkHcyPRBFbHQGpX8XoE6G1XvJP3v3pZZ4EvVW
         KsAvCAYectpC+7XBAI9YxLJ1EC7H2H5wH8T66e3K++GR8+OIvThltWkPjdO0lVi2atW6
         Y4EjXly0hfEF+WSnLU4zHtxW66BRTtY6GL75d3lRoSElgIvvOOg91SKf2mtwwJGx52Gw
         nmdbbd1Pdlqen3x4iZXC+Z/ij8OY8Bs0uUP+lnXkk2rbvac0AGlpvoVtslBSIvnUC0C4
         ZSYDo/8pwqb+oP0zxgG4PSFLgNW+1bZ8o+KcPFCJ24EJWs8HKO4xpyan5i+v0x7wQium
         3bbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
        fh=xgDmZZpq+ZM9iuFy4fJzeCTd9zJWhDX4m3CS+yas6R8=;
        b=ln3lWM17sRL9fFbq7jCX2I9pl+OL1lJweyJm3uCZ2U7/1olOFFeWF73CR5O6Qspndq
         4mL3Dt/uI1WrTc82DNIRALE6XxAirC8BdrUSa4MxonKW6Nk2GY7iEhqSm/7rXxXhclct
         Qwx3nmVegCS64ssQaYZNkbr8AvKBQPoNtas7TFskY5EBM2jNT7Bef2AQroIjOzwowzSd
         BVIM57YhIy8a4O/sr+PSvALWO8XbglS6JpL0quoBTwuxvs9GvfCwaN5/3WUOXhNm9y5e
         QBVThhAIPkDdSnEAHoduJ+PUE/xoTGI/dnl6gw9o0vgvjS2mZ/rvlehcYd5qM5A7rcNz
         zdSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925630; x=1797530430; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
        b=HvY9CnB5fIiBfue2JTRJ6ZZDxHCdzhO3xuKumWqPqgfDwbZClWWgch6LJ7Ozc7eeQA
         VKVsh6aGoUQc9E0pFsQJHnZubtxqTpha77tzPrslXY6Ler0ai5cQJT8hsakD3uz5h0G0
         Qh9i3y4LSFfe+qaEjM3zscK4Lym6zHanjFklE8syVyFaP4mEp+zl1s6F3MKhhEkSPemJ
         cTCAkLGbY7oU/fA+7qcaRzBVijN9w0dNmAUnPa45U2nMQw/SITOgnJD+WJnh4Q5sreic
         yyQ3OqDci/zGAf57VrFYMDxUvo+srLEZUqISmBr/5eDxD8mDCOg+dYvG7bwXjvwFtgUh
         wWHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925630; x=1797530430;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XW8NU7XB+kYWPvyawO9o4nymFwCRlXG3Im4ip6HS58g=;
        b=a9JRcndOlKm6iRi/jD/9PFfzR7yMVikSGhiGd+zA2Z83jHYtVL8EJuNiNjPE0fXaUQ
         Xw/nX2pdTIn0C9lMI/atazson5ZkHPjqaVjo8WawDlGSMA2J/N1WTF/SCMy1XMouqXkr
         naDbNl9ySTyfRSAuOIkfmpHeomDAogpVeDtMmYti5hqZopZc1YVNgeEHhhNc3DjkoebL
         O7oULZILzf1NjUvpdAMNV+wwEBBAoJWnzlW6JnF5cRasjYuDyAmA1JmT3XNU/dTwixfW
         e2lQoectIaUhfqV2CqJ4KJO9m0ncQ2aBLD1lnuoXc6vw3SYgpiNHRMIA0/jopI1d2wQD
         7U1Q==
X-Forwarded-Encrypted: i=1; AL+hErHIc9nzL2ZPEk36jOMKYbYd0/m/TzsHf6E1Ijq+itoI5cJG3b45jnI+FZql2l9yL2cCKkXVTU0lVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHX1RINqPOuoNPaHPYQNMbs9DvXQK0PzuJ7YXi8E4bgrMIeLkIw
	t5BkY7719NPc+lKYuu7FbieNDloNMYr0eesOv9mN/fSfIc4JiSzzbAYLOcyj+MB1jF2g3dw/6CS
	ex3ZmyOdmyBtfMtyXay/MyuFVCus3TnlcWyv/sCYgvkYvmMDCHqiGq50vfBF3n6S/r14HBfoYcW
	GXQXNmnpAHFu45KH/ZLn+nm4niuf4ckOr4ef10
X-Gm-Gg: AZFdTZcnd07l7+YWFWM7kItcF1ICzeu45KzWcDZNpWhnIijszFHMqyPjXQOmKrG013/
	fN7d+M/bPBOXY8pz3O5Yi7cuO6zilGTUpmc3NvdUK0SiLEgNs79cV4P4GQvEW0Lz+dr+mkHwdr9
	F3ki8qCWkT2Ko7d2XongKLFGCi3qqCZKyvmhPQRu3nY5Ik6t7R2ze+vspubg==
X-Received: by 2002:a17:902:ebcd:b0:2ec:ff7f:6f8 with SMTP id d9443c01a7336-2f47ba1059amr1488205ad.57.1796925629838;
        Thu, 10 Dec 2026 10:00:29 -0800 (PST)
X-Received: by 2002:a17:902:ebcd:b0:2ec:ff7f:6f8 with SMTP id
 d9443c01a7336-2f47ba1059amr1487565ad.57.1796925628678; Thu, 10 Dec 2026
 10:00:28 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127113326.390398-1-202300460064@mail.sdu.edu.cn>
In-Reply-To: <20261127113326.390398-1-202300460064@mail.sdu.edu.cn>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:16 +0100
X-Gm-Features: Aa3M54qANPZWrmiULoUbKF35spUIvYumfwhcrWnSLgcBkZBvCMokpMxgR-GAlI8
Message-ID: <CAPx+jO9_Y76WSk86yOBKD9TrFXxWdpkYK3v-iPpE=FOt+DuXbg@mail.gmail.com>
Subject: Re: [PATCH 0/2] pmdomain: amlogic: Add teardown for EE and secure
 power domains
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
        jianxin.pan@amlogic.com, jbrunet@baylibre.com,
        martin.blumenstingl@googlemail.com, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX4l6wz7a/rtjX
 47vSm25L9CrlG81Dg0JjglRAuFqofxgfwBJMvUpMYYFDqIAe+bZQ1IfRKi3OrGpX+eF9TsxqNL7
 YDEdJxfjgU6utZsoibBnCYMWWCIqKLIMCR0xG3YyFKrrJc5N7X06jBVVTfWZPXfJjmuOGzq1BnD
 4kY7Kw2h/A+YeuL0HIeovEL/aFk47Ihd9Gk1jfSaU01IchaXPepof49SLyOVHC16U+c+Trgf/a5
 Q2IHEesAj1EqxohLyZ5z61WZW7WCVFjo3Ey8mXk+x8YrKiCyVhFL600Bzh7qEU9uGMOFDjtr5I0
 JdUNLCtpc2DJSdYEz88up451nrJIDaWhMBLnnswMr33gXml8zKnG8NiNi/aBKFf8L69Vh7+sc14
 aF5pzYJFYYJANBxaRJC8bU1yIL09HtkN6pPH8NPHNeOxLFfCtskGiCHgJ52VZVSgcMQZpx2TW4i
 ZClTiPQLnysTm3QICNA==
X-Authority-Analysis: v=2.4 cv=RaYFmFtv c=1 sm=1 tr=0 ts=6b1ae8bf cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=u168348wJpTsx5GmCvMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: rsrkn26IUW4HxpnP0OG_BNEj8FtGf27W
X-Proofpoint-GUID: rsrkn26IUW4HxpnP0OG_BNEj8FtGf27W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX7sN1Bhd5xVRv
 2OpPb13MqBE5ZWV6VddbEfsq43egmbT13LhVQKokugez2dSRbP+uKi7zYjApH9EQ1XHQ5NZOXUH
 g/RYiXK9r/CXvL0hnuhNW9of1k/qCBY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Fri, Nov 27, 2026 at 12:33=E2=80=AFPM Tian Xuechen
<202300460064@mail.sdu.edu.cn> wrote:
>
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
>
> Unregister the domains published by the EE and secure power controllers
> during removal.
>
> Tian Xuechen (2):
>   pmdomain: amlogic: Tear down EE domains and their OF provider
>   pmdomain: amlogic: Tear down secure domains and their OF provider
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5

Applied for next, thanks!

Note that Sashiko had some thoughts about clks not being gated in the
probe error path and unbind. I think that deserves a separate patch
though.

Kind regards
Uffe
