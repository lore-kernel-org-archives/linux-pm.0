Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925628;
	b=Mo9HU7L1rPnAeJwYC62OgtQ2LxOSj2dlP1yc4ZgRQ+pxDpQq3T+3Pkgyu2CjgK1XXLx2
	 HAFQAArs67mZzUf23HEcJVqOTRPOZXsguaHppbVL2NghXRDAOFpU3DA0rxWcB4xbvuqQc
	 OcJvifkJyakKLZ5JRH1HNz1U9CqYKVYaCsAUCAQS+G87qW7CMloQ1f7a3QAvile9dyaCc
	 BSkoi7HClEz/hCubloE5KzHK+5+nnWoyhtCcqj6bjzG6deMF8BAMIdA8cotpODEGALL3A
	 jrlL8WedA2cq9zQNM3PyUbJMCGBsUaxVnRCoMxjM2vmaZfFWfFj5b4WTPmTXHwmghvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
	b=OIjX15v9lMBRF5JVR/2DyzypUQr9MXFlxuIIhkuM3tYC6QcEI6Tqwivo87NpxNA1yM/g
	 jHZdBU/0XahGNnkm6WCmXuJSLWkziOVnD/e1ZIJmZAQViPpfDFxrsHlNZn3aBmQ4k0K30
	 3g2PkT8x1qadw892KCTjRDRm7ho0b/SSJYOLTnZe1we5MDKr7NvM2ERDRPDtYNWi3WMxH
	 rz7wdFyRrq+s27rrGDMbLroYHH9xO94TU1hTe1o0Y9R/wZXhr5WWB0dtsKGnNet61HLta
	 wP0weFcfqnlKaNRvm5frVl33RQPrb/t14CJQFFX5Hj9ss5gkSEpyxoaWqpbtZGpFmJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIfICZyW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8zrit+n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BABC606A688
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BABC606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UIfICZyW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q8zrit+n
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADs2Rh1715581
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=; b=UIfICZyWfsn7x945
	Lp+njpP2zWxTOoDOTsuumjqSgMn+tYecIoWJTmVARrJseDy/HQQ5dgx8fTXSWW5h
	b9QT7vMs7kt8m94B3Al9Win5DppS2suulz1Ds3lwg2O3WioyZ/ls8V/qgjZewaYp
	dg/tshW7OFVyBUaY8ob5ZZUv7GHLXKWXBUPPASC7/+mF1T3fYKWJqu0z1VbT+TvZ
	YxnzJrITxSmCxz6MW45ZBI0+E+ZlD8hUscy3t7D8j18tvpgS9XCD/Vp+5ZZMwISZ
	xjVkXSolzN5tVxY2t3U9id5FgUjX6E2kMZd01EoE36nP1QEynY0gf28sLRruNVDx
	7qz9/g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd9den-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 18:00:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso28732a91.2
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 10:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796925625; cv=none;
        d=google.com; s=arc-20260327;
        b=YKcbU3j2s5yOpGbCKuZa2zJGNCeLB9AzXrhkRqjoqfvSkhzrUEVHb5GnB0Pgp1lHdu
         IZI7ZCTa1LMbY3gp75R/oebKiwM6Z/DWFeOb77D6nYC9qbJDdDaoZspechLahWygadXZ
         XY2ViLSh18UAF0XnIb6ZPp+/hAeO/POZLnMOhbKnv17gylnuXedjMBiL6DPziLFYKWZY
         cInmbno3+QiG0G4/L9Ud9LK/yVMSvM5EOcRsIPLLys4vr3oF8yGjKNTePoN/4yPl26Dw
         nT2kw47lZPz0R7dnmsGYfc9Ji/e3PcRAQ28Ui6N65b8aVXrqLipEVr5i9gZEKxfxfwXU
         nClQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        fh=EaeX7opSvsmbNmaMDfG0qo0j11gmYAeUgSUf71603dE=;
        b=F62C9xoC3pCmj0SZZ4zaE8ADv01i+6BiWN0BWOtaKiRPCgmpMJhhC9Wj+KZBAZRdKt
         mKC3r644d3cMx3QrLl7JRyknwBMtG2b36S5ZLfPSciq8I9+hvkx8ECI4CzzZuEsQ6wAp
         aM9ecMzLacR79ShmJMJ7+8F/CNixxwSdHi8htqz8kbPzp/v+dKeyPkqQTtoc6kQWklbo
         Javq0qEUDhk1+Ybw4LTpqjHHYARUuTXXHGg6qbP7g7J1voo21BUnN7ZHPr+HVKCVmunf
         JM1D3G9rjFWorK5budseN2fz3mZ5UUZMwLXbCYkbjk4v+qMCOudISX/d74pl416ls4mk
         eJfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925625; x=1797530425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        b=Q8zrit+nCIKbCGpWsSyJlWoxV7aPZBokTXcTN5K95LwlX+VhTX72bJWWG5VyKKhW6g
         RBLNg5BfiPQ8pB8CeSkwiYMfLKJL763agRebOP18qrMa4FcCjSH3gd8FI8YQVD0fluhg
         kgHL6/Y29/+7j3F9KOS4b83fKVb5P151ObqbizVbN3Hr9WWq6//CUTg3VTSVhhAEymKs
         0/KZIOHz9I9PnkrrDZ3Dr27Y6invEl5HoQGihv6Coec/cqpNAoqmmlEOiA8kZfF/A+yJ
         ym8mF5wwAczF8qqumOoFZvZHUA7Rl8j1bohdY4SJc7IfH8UmckcZDy3C4QJh88MLgQcQ
         Ilyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925625; x=1797530425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nW+1crfsYeoX0+vkccNFAPIcryhMpMcc+O+O6KkBQoY=;
        b=iycXYJakc4fH+I7sHHXDISOoaago24wDU1Ey0jtrvrkEDkOPqwDO0ODdI3xpaMf9Nm
         O2SaQC2PWhP3lCNbxj2eDvUiEVmXwrYxTHWMXU8wimepkdA9KdqEDgKxgYBD3HTSqzJc
         C0jJrK2SZcL98O51RFe9qRxnhiDPIhtH3h51TfBVwE/jWv/jn7IOY4UR9GO+FGdhJJjz
         NrJJZMyS8kLcXhpuO/AYWnJhUIgThuHA2IMJ+cK/piamWNyfNClqtpSe/H9HgADVqGqP
         T0seTPfvTBz15eCMjCanEkbPYYL7I6IJ4yYveoGtWOxemPGsfA0r52putBnkERA2fm6G
         C5qw==
X-Forwarded-Encrypted: i=1; AL+hErF9cdiVso23jyLJI1K54r6tYeZYNyD0R6bzXHEGak9HsttZ9XdCLr/h01fOUfplzD/wCOHu3vaPUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7UlflG8aloKtgU3YPEOTLTJaAzERdLZMmfAQXrjQsg2PB8UbD
	9IkhC26c/3efE+V1RzmjT8zQyEQUnnjD2lCdOec8owybkf2/UM0lmvPFZx4flC6/7ggj3uGwlhQ
	xasX4k0eSgqsr8cxfF10G5/MH1G3w5raQw4KaZ42tQCRTV5HMV+e/5g/91OKUgKC9YhdEqC5Ll0
	CilirescsBJCi4RIvTA8Iw4DDr5Z9IZfMPnUFG
X-Gm-Gg: AZFdTZeVzi6UFsDkvuB0POoFWN0IciHmsUhSUucRndoQZv3MHHPggN/rLh3d+NTUGxm
	m6aJjB1YlMDIlson7v6uMAhRSVHJ3oJvZMnpw6Dn/dHKVld42RKeAJNyAI3zkBeE4AviQZixbBy
	s746OFYWIJgcAIhYZY07UyCTGpiEGf0HxEMtLxe7MJD8sqPibqfK7dcB/s4w==
X-Received: by 2002:a17:90b:560d:b0:3b4:ac3:8af2 with SMTP id 98e67ed59e1d1-3b86f6bab5fmr5811726a91.27.1796925624824;
        Thu, 10 Dec 2026 10:00:24 -0800 (PST)
X-Received: by 2002:a17:90b:560d:b0:3b4:ac3:8af2 with SMTP id
 98e67ed59e1d1-3b86f6bab5fmr5811689a91.27.1796925624093; Thu, 10 Dec 2026
 10:00:24 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-pmdomain-rockchip-cleanup-v1-0-a19f5ea7d555@gmail.com>
In-Reply-To: <20261126-pmdomain-rockchip-cleanup-v1-0-a19f5ea7d555@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:00:12 +0100
X-Gm-Features: Aa3M54phwK42aBt52TYnf24CCLB14zUlu2tCCPjKDVv6z-bDR4GQu_ZEl8fBD2s
Message-ID: <CAPx+jO90n8qH01Pxn30j7cZvCD_s3F7t6TR619E0N_N0kev+mg@mail.gmail.com>
Subject: Re: [PATCH 0/3] pmdomain: rockchip: probe error clean-ups
To: aiyengar1990@gmail.com
Cc: Ulf Hansson <ulfh@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Shawn Lin <shawn.lin@rock-chips.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
        Yao Zi <me@ziyao.cc>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: wuFxOhxjULntIUUza8YLH1vGP-Qokujw
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ae8ba cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=dM82IilDzqbesE6T6wEA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX1G0rU3dMgSUL
 H8H3KzfdTZ/+d3IePSmZiEgvqWHl7P03a8Ts3Rb0GHmFt03/eWxAroGRDOIbpNqZJMW50aoyMt1
 tEc4xjRvq1ZAlSo4PFMgxNEoNgHizM0=
X-Proofpoint-ORIG-GUID: wuFxOhxjULntIUUza8YLH1vGP-Qokujw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/AI0ZGCdkECK
 zu14b7Ior9/yajquhfMbVrPquq5WtxZCJUmM4J1JarcUT+t/yhe7p09ksWml21bsbL5VnfAUjoO
 tsOcqIHPPWjjfmkmCzwcDI24thvbV7Iy1drcupfnb7u1rAOnk/SiQy2wzVs4WYs4cSmO//K//2l
 8pGWapjUTMclDq2qR9ixoD44+CHkxgz2k4gFpGSqqr8yQk8xFc8ZCDbgBqCRK2trdSsjHOmQn8T
 wDJt33iJct4EFACjR1cXU7gqDh5zqyZj+VoxwohxQAH4qTdhSo/UGoIQWfZapAi63OmrlzMfTew
 O47DLG3avSCYx+FKcFOlcgb5PBbO3cLQAfxF4a3UF+sj7lf+U0ku2fFxlJeScuBT/FnCeKG07O5
 VfIpNQijl8VYUIKxapAjHRPWKU/aqZaHdmDPEt8iC1iIwhYfuBEStvQaNC+0cR2+OxEPxc69/6N
 cmqYi5p0elZ0OM9ktxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071

On Thu, Nov 26, 2026 at 11:01=E2=80=AFAM Arun Iyengar via B4 Relay
<devnull+aiyengar1990.gmail.com@kernel.org> wrote:
>
> Keep the error code of a pm_qos syscon lookup, use dev_err_probe() in
> the probe path, and report each domain error once.
>
> Build-tested only.
>
> Developed with Claude (Anthropic), which wrote the code and the commit
> messages. I reviewed every change.
>
> Split out of v3 of "pmdomain: rockchip: fix the probe error and
> deferral paths" [1]; its fix goes separately to the fixes branch.
>
> [1] https://lore.kernel.org/r/20261113-pmdomain-rockchip-v3-0-b7039ca30b8=
7@gmail.com
>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
> ---
> Changes since [1]:
> - 1/3: the pm_qos part of v3 2/3, without Fixes tags
> - 2/3: v3 3/3, also converting rockchip_pm_domain_probe()
> - 3/3: the rest of v3 2/3, on top of Yao Zi's patch in next
>
> ---
> Arun Iyengar (3):
>       pmdomain: rockchip: keep the pm_qos regmap error code
>       pmdomain: rockchip: use dev_err_probe() in the probe path
>       pmdomain: rockchip: report domain errors where they happen
>
>  drivers/pmdomain/rockchip/pm-domains.c | 122 ++++++++++++++-------------=
------
>  1 file changed, 50 insertions(+), 72 deletions(-)
> ---
> base-commit: e9a9fed57b72b811fbaf62673cf56727a3358899
> change-id: 20261126-pmdomain-rockchip-cleanup-e067a69909bc
>
> Best regards,
> --
> Arun Iyengar <aiyengar1990@gmail.com>
>
>

Applied for next, thanks!

Kind regards
Uffe
