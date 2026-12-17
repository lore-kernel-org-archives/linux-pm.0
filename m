Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507439;
	b=iSdro1J2XaIIYTP7jUmu3/7IpyL2p6zMPvxF6bX/fBsmLUPB1Lup9wolQRwL3rf0/xuY
	 AyzEv93jcdPqxuCvA/9Ofi7sLFQxr7GCxIu9q4yDd96aTKAdIK2LmNXUh8HwBKLpEc7rU
	 /glZw8dopA63iVKLpHQbstXSPvsvXC8ei+NXbZI62vcO6KNQAr9r1dXVLqL82bowF1w0K
	 Re88ueETOjuszxH5SblWT3WzSEBXXNK2C5fPT/XFc7n4XJtrVQzg7DC04tIo8T00aqSS1
	 kuEoeZNkFT6rZ83kd8+vk9j3UoXUZWkfocBU94xsIYxqKsgmoUxXSZcp1rF9TQ2pDow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507439;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
	b=EEAYaqddpE+8TemtbAKeyHQJ9TsrXb4Fzh+bbkfa+C+5BRVltcYoRsmV1Fc2V+pQLFSW
	 4hc5X5DiA0BM1KYBBBTFyUyn5zC5h2//3bZ6MbGm2mGe8wKhEH7f0V1iMsh6RUEaz/vbz
	 FMMrMJqxoyeH9NekrkqZw+u2ahlB71igwvAzZPVsF1QN4mrDU0xHImKfwX5vOfktyzgm/
	 6kZBuXfraAdVir6Zuyvpr88b2QGVgnii535K8qJnIjWa5xwjEKQj/sBsnfk1GnXTzEEeC
	 bxy8edhf95xhJPW1h3djf1ucj7qKtcb36FcTEPaEhmxpv3gS5qDj5yRAXZ0k1J2mgIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I9Uza+km;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vqb91Mbg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C71606A31D
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I9Uza+km;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vqb91Mbg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQggr454177
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=; b=I9Uza+kmGHy7bdMT
	hiarU9pu67NVR+gRMFlOtSyO8ZxaIILtLrQoj1O1b3Od5zCcbxL/zbab0XL+jPF8
	nwJGxBZOwdRRq8X+srATanwsV/wOrZpjZBKziPmgvhgo/P4rNcXMr/nv7qSuLI0P
	XfJENk/rXSv+67qhx6zU5diOvwgq2BNI1+qaf15D+BpYRTHGNzlc8P+rKXJfLdkP
	kBe7blImG6lWPLGn5FllEIQTHs0yTw5p1R3usCS02ekyNJDx3Xoz1REODN4X+60P
	nTNR2Rv3l4u6pmSO6cvzS7N5ntSMX2J8F/Zv4SHjXDQ4p4dS54oFR6Bg/VZA5yxe
	fZU54g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rxmm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:18 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so540298a12.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:37:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507437; cv=none;
        d=google.com; s=arc-20260327;
        b=q1ulz2mx+g6Hxk6uV0AVUf5dmwYYjL2c+YZKIgwdmlBMWKpsBucz29g0mUgDTYgn+p
         vHPCGudvboqQgR0rtQx+tjvJ5Q+c3aQiu0876SwbQADrnETxTfPBGFE9WArT4KYYk7XB
         iQscmVpTVgf4nAZP8f1h1utttQrfXY2I9yU6mbqU4iV2rJqIZQtTrK5bJ+pC3pBnxUQ0
         Whld4B+H9nnNaXSTVxW2R0bL2PsT6IeUp02rEbkwc4WD+JCwrFTEBHbJmL3AihCFH0dR
         NQyiBgCaJOlFgDPR8x64V4s6C7phgmNoXB7egRX+eVUb/sOXgNJobw990qO1Y6WHfPp1
         QYtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
        fh=bOMjW2Rs2MsjvVypXsvQU93ZxIveUUia4vxCdeHU3Wc=;
        b=BnqbT2UzP92wHzRgVEIbwNZneeN+loN5VEtTsdH2KUEjZSDoWlsvtqeAQEiKghSAAo
         5OIGQ8T0p0HoYsW4AvmlpLKaqVNM4kdYcYum9bgCNwxCpHr5cthtvxXuuiGKVnnPkmKv
         84ER0jHy7oBXBO+YnNgx/BXuJBsNQJ8Qh8rYjTi7YdJZXUkInAlsJCw6ihSoIAXfrNS8
         1rPilKWJwpmBrtvh2n5CN3zx0bqqhxw2ezPKW1ZF5TFGcjbI1mRPnUi1f18wvNAnmsAR
         BeoBr2jeRaoKw0EwcC5rLOEi96Sugw6Q/ID6/Mq4ELMNEUZ0Dv3tiNSDLxHUURdC46Rf
         kWww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507437; x=1798112237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
        b=Vqb91MbgpjU6+YjmjnTaxqGp2O2RLpnYiDkYbHYGGtIzawLLM1o7f8f5tOpCZWlPDV
         Xolf2XF213gnUuGNJHGEFYnS2uwibD+dA/exBgciFGX17u4w5jgTsri01dkrm8vL0kAs
         P/CE0YDtum3rItiCSVYcupUraI1o/G5VDqF4KIFR1+8lL8s6J0ZQUW210OAj90bV0M/n
         g2zpeBM68lzQ7SPZoCsb1N5NqMEfFpkA/+CyjouUTeSnnPV7CyjrCvkqyJ2wzBdhFgha
         +mCit1xrrO1yFsbEcw5JxagjOjmXVaIZ5CXPoxZOGyoShY53gtqyhF9yYooUyUUm1Jpv
         F05Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507437; x=1798112237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1k5KYyCkVdTQLwfgCjF2oZmJeXamlD2rZ9zVFJIf+ug=;
        b=pk4knT7UvP5WJLm/2R1LC2B2RG9SahUwzMUnFxz/i+N6nZsgWUi1b7SNh2ZeoswOSf
         Z7EnXXxWlT6T6xV7g/YQA8hvHrioHXz70Cu7swy4KykXyWFcem5IB0q9dZ+Y5CVIiW7v
         z/hR48WmS6/Fb9cakKR2WqdYJcDUWyB6LnfB7AZUeP+F2o1+lLqlzCJeigPU+wI1ewdj
         Q8b3wGs+qyDbYVVntLTBGR24moZzPWUzrzVFyxcQ94z7dPa2m8GsFWmxgHMCS6Qfbdm5
         mGCmiErC8eP/CuXPb03bzUAO9KJsRVrzGJl6slh95Igz834YBGJfrsg2N0Ni/16iegk3
         BhLA==
X-Forwarded-Encrypted: i=1; AL+hErEtCepuDuhb+YgbM1pDqn0/dAY/ulA8C89SzyATUObyQBLpuh6GFreG4mutYHPTK00FHub0neUuVg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGq4dYFgeTv4VtPeXHq+KQKmRHhc/AmPDJZRbs47pdE8PQhFy+C
	xlMvuyvGooDQYKJnYeBdB2qziTLQh5S2gk2CgdMaQlGR0cb1R/NEqUX+8frQxaftteGh4Bf+nA0
	9uD4gnRHrtxgtnkbUTnaB8V4jCpXCW++XeC8VkEW8OIENQj0fC3WyMEml/OwYQHiF9niDbaZd/t
	D1vu9xN9fstq9tQlDwSFRo5uLWVV1Q3Tnr0zXX
X-Gm-Gg: AZFdTZdD+midF5z1EW8OVK1iFpPXg3Ac2e7VaHS6dGlV+w8ZE6eJi3Sa1Nlc0KE9Mw5
	upciwh5Yi6Dj6D3Rzkdv1dk2kMCA2AXIlkgSTr2uptX1ZL2Z48cS1izYG4GcvZ1HNDVAcs530tg
	Zkp3WTdbzcQWN/PcGTWOGKVT0qs4N/FWp5QrZutrTBfT7dFo22BegaPIMtyEMk4shuwsOp
X-Received: by 2002:a05:6a21:3285:b0:424:9fc7:c5af with SMTP id adf61e73a8af0-429e7ca97c2mr1765552637.17.1797507437458;
        Thu, 17 Dec 2026 03:37:17 -0800 (PST)
X-Received: by 2002:a05:6a21:3285:b0:424:9fc7:c5af with SMTP id
 adf61e73a8af0-429e7ca97c2mr1765524637.17.1797507437020; Thu, 17 Dec 2026
 03:37:17 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207171927.59379-1-s921975628@gmail.com>
In-Reply-To: <20261207171927.59379-1-s921975628@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:05 +0100
X-Gm-Features: Aa3M54oisJqmrlXbPLyczaQfRsAEMtYJw_R0s--qInm3T25sCv17e9JqH-4L_Gs
Message-ID: <CAPx+jO9kd6MBpVsmrR1DiMc8mG3B9unKQa8uvNw+E07Q0rvxfg@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: imx: imx8m-blk-ctrl: Fix runtime PM usage
 counter leak
To: Yiwei Lin <s921975628@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>, linux-pm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: ljhTGloaiz3HoA8f0jFTGNYTeiYxzGQZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX9YOvyo+GrV5P
 u64PaqAvujE7Srqq/QvydaZPSe+AXt3VPZWkEBRkQ71JsQaPO0SVh73zb8CpEt8GQfsX4jCQ89L
 Dqlqcgpv+Ms77ZdRtU1jR/0Y08UX4cM=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23c96e cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8 a=LBGV95JceFQuPativXQA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX6VLGaNIlE4Jv
 AGmoI12KShdRXHZYXwv/tD4T8jUr5j+2bxPSzU4jEecgYK0CI1zMxc0/FlQ6fbUr+aKVLZOmcfi
 oOe4ffFVUrsLQHQsle+5Y6QzIJGtv71ZgZo45tY5KuUZ+KruXTZ22USsCWEJnhSHrnuN++0c9A2
 v1jxDP/yF1jKFmOeTyCOOmqHngmQ5LBOFmrBfNuFBjgjqZoXPp5qzDQsXQ/o9vikz89N+ZLNp6S
 Aegd1rghM0dPC7rBUqKCG001SDABnUcUjTiXxMrfE612Qpia5Ftel553ud37T6qKX/gM5mJ7kAL
 oZt6NGkyM7WS4faLwMkJvpueaj8HSkm1weSKeTDRLa/vwBC4MDFYtBFOUbs1AFL4uOF+POF/25w
 uH1ul8B4U6/x8vjlE4sMgW7PuJ1StgEtZFuV0ogPyLzgjdEmN+UwV2yzDGmXi6kgfNpdb0fa5aX
 vHRTPr3/nKFa7bR2F7w==
X-Proofpoint-GUID: ljhTGloaiz3HoA8f0jFTGNYTeiYxzGQZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170046

On Mon, Dec 7, 2026 at 6:19=E2=80=AFPM Yiwei Lin <s921975628@gmail.com> wro=
te:
>
> pm_runtime_get_sync() increments the usage counter even when it fails,
> and the error path here does not drop it. Use pm_runtime_resume_and_get()
> instead, which leaves the counter unchanged on failure.
>
> Signed-off-by: Yiwei Lin <s921975628@gmail.com>

Applied for next, thanks!

Kind regards
Uffe



> ---
> Found with a Coccinelle script that checks runtime PM get/put balance on
> error paths. The patch was prepared with the help of an AI coding
> assistant (Claude).
>
>  drivers/pmdomain/imx/imx8m-blk-ctrl.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/imx/imx8m-blk-ctrl.c b/drivers/pmdomain/imx=
/imx8m-blk-ctrl.c
> index 9df933a7a2380..1d93bd6a62a01 100644
> --- a/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> +++ b/drivers/pmdomain/imx/imx8m-blk-ctrl.c
> @@ -132,7 +132,7 @@ static int imx8m_blk_ctrl_power_on(struct generic_pm_=
domain *genpd)
>                 regmap_set_bits(bc->regmap, BLK_CLK_EN, data->clk_mask);
>
>         /* power up upstream GPC domain */
> -       ret =3D pm_runtime_get_sync(domain->power_dev);
> +       ret =3D pm_runtime_resume_and_get(domain->power_dev);
>         if (ret < 0) {
>                 dev_err(bc->dev, "failed to power up peripheral domain\n"=
);
>                 goto clk_disable;
> --
> 2.34.1
>
