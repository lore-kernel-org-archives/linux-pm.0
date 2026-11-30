Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058560;
	b=GbMQ8jRD+iS5H1RhhKyWRRuRzgeY4yzWpCaCSa8Eiqv8ikrJ2gaGhE9q4KaOWZ0FwW0a
	 lVFU8r7VktTqVZZfwt12Kd30EKNNo8Q7rMZJQvlLsbQOpSVf7Ht4fTO2G3clTG678l3T6
	 5E1hFFG7IA9ShMsqI9/wYjJFQPb+Vthn7MHwQREs70MltfqTGuVyhbeE8vveo38HiWFcc
	 3hlUDEBMjG0zYJpmUK12wfypiN/WjXnIImC+0c3ECtZelaqxrrUx+sgHxHdYh2eghs1yu
	 p/cf6Gw/4007uOrIY909WBIHMyTAA4K+zWM+Xhc+9cS43Jgrh72XmvssFQdPPcpTikw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=;
	b=C/hneyo8voqx8URJGWk4e/+CW0+MqqzOaWidUgs7EUWOzxzxk8929xIteoq/u5p7BzbB
	 CkwHs2ERWAOyG0GJNs2Kqvb43mrwOg61wy0D63Vb4pA/4ZxSOrdn9hyJy/fRR+cZjyZLr
	 F0xJ/8peUdTntx9JM591cNZF/NTOs/GD0I1ECJ4PgHbvkr7WDh1nHtbZOrwKSHbSk3v85
	 tuxhulIWfa61Yj+riE4yQ9X3BIZIDZvs1C/Y3fmVn2LIYn5b7Ogd9VjNyHZK3GxeXLliO
	 WlDdJw7fuvfRPzNY+6dKQ9Ft+a10oLBHkU2yEEcrrOIfWUocQE7aTALfMsX69tX+BHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j6XsMDlH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cp1+J3Jj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5C1606A33A
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 17:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5C1606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j6XsMDlH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cp1+J3Jj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjrBn3116148
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 17:09:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=; b=j6XsMDlHfWJXg2Ei
	B+50XkSFYp75M2ZAQhEN1GSCQ/53UCD3zVkHy0/E/7hmguOBTuvnP2WFjdn9DBCw
	ZALd8gnQmJQfhC9jleBBmcANpfseHJbmRJKMcP4X4t8jnvK1KwqNSmhZlQ/zWq4y
	eC00GGSFSpwQqmrHaB+TCIT6bm2e039awgt4PjmZM0/wHpX4yD8GijmJ/udqLpRr
	fzHtxbM/+iuqtIkqJE1Ztf4K5SixT29iaXgeiISwERT0d4vD/1hffAPajpNjOFCS
	LOdJ4NFG6fK4HPCpdQ/ZTTIy8nrHdvq4GmRndYbVoAzkhQV2/fNiBP2Cz5r7THYx
	uilhEg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndt3y5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 17:09:19 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so1340438241.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 09:09:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058558; cv=none;
        d=google.com; s=arc-20260327;
        b=c0ow9ohAnlHOe2Y7yuUo6RAQKIKJWNBnDBh3jqi2eO1zIF+y2O8Fb5MEYuIo4c8vum
         Dqw1mZwWzCowHM4nDfv3AaDH4xns0rEIdCAWbTaI5+C71+MtH6XSrjPmwefukkCAnemF
         k59kxpSu5bgQcjiPvTNiertPl1atNmK9AVEANcdr6ts3OcvY8d3oHZtlabgVguEvowVV
         TFT/Q/uhIo12DJtlvo3vLMShyDbwy0JbwsJ4qKJQImhBeuMmfiL5DLE2vJydFWUNUWPd
         vwZ1BPWoYDS7Jqnd2MpDUWHMBFIQ3oMDamBoX36uKLP4vgWlQXz/Lz5hXksqIYEmufTv
         AwwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=;
        fh=44BouVJQ4psyHsRW0QXddT0in/wfU/bSjEUm41tADCs=;
        b=akTlZd++1Y44C133PNyFIODCk4XWmC2dKCC7AKxDb99+QeaoBgV8WGLVok2n8P0HMp
         gEl+csE8avBm02b6yOb8bn6sx0HM5B5IpkWh+V7i372p+5I6UOVmGzsssAVN4CkeR9QF
         XCWI10yI89TPZocoA0tkF+lXCgQEu61w7VqfgNdxo4TeBXbDoOhjmFAiGmu3Bu9QN+3v
         M1AHOhVBsI9NK9BM2jRNhanHQbLxg9Lsh2zWj3bfz68AIdPLdgvUpBT0lY/YNmqsCfFI
         ih7VAbN627rXDAxvlsB/XA9F3Cu7tRcWNWkyAg99B+cNN0aiO1kEqc5vuhVZnw64OYYY
         twAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796058558; x=1796663358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=;
        b=Cp1+J3JjlIOVrm1jWWwDRa91nLrhzOzTomcZLhRyFeMOgs2XFm8YpICM6Y5ps6KR6+
         lMIsAX6DlO3/bPXxn3yBUdUONN2oZnI4g7ucSte6+tedcezPhtYkcgKqC+4ti/d7qLSl
         uIFn+sqW1L0IKcO5tRFwgNuSKq5r5bZBdr6TfeDzjz9PYLVKTvpPdfv+QiHEoNr10Onl
         SBoGv7+TXEocfqclr6PEF81hWJMHCsjlboUEigcvZ45zRCMoCHNPpkFfrXn0hT3USQzJ
         AU4PPA+TFxLu3fmdGAiLsG7eUojs7ELP5+C/RZ9sdU9IVad4gTF2h+unTt/lu3D2x5l8
         A4Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058558; x=1796663358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CngtSx74MdLOM6+IDrmkG1G6ufUlCWxlzNuK8GP/4wY=;
        b=s8+sq/q/uijXJDH0/huiJU4d19/pfWRFbNMD9gmHmrvmMY+TXX7D0j1ZQpQ3QXhqgY
         jnayTTKaLys7nGYYxaa3v6V+xTcFMQP6mXJ7zrDBG2xj0v80uex8Amsdy71yXE23pr/5
         hbaIlZ87Zcf8NJeymtUJdZHch0wT8mHSO/q/Beh25GLCod9TafVvtbzPwQGY1nldNN8x
         3HJqomn2v8T+PvcLP7HwXe/19On2RkbEtr+yhP37LLs+jnxCrgc1dcSOFwFwuPTZAxp4
         VFpsDy6x/VGrE65TzdKAiNh9j41dZxHnSg1T1K4yBZLCaUsxxMi2Ea19hSTcJuJdxj+x
         e+JA==
X-Gm-Message-State: APuU4Z8CyNdUL1yb4w1FhnUgxk4Q/2XaEo7YWNxdMOelXm665QyizgJh
	t89r5n25GPZcm/Nxs7VhshxBgeEXCNjzi4duhDi80G98I50rQAy4RdAJ3DGUCQbvT8shG1941sI
	nY01cJRoHRiIQabnwL56G3smdOlGVlqyWuHUFJugqtjDh8yPRhXom69ZGSQvdjZeh0/uBx2XCpI
	kPJjPwzZqVJ0wN2nc39cRleLXi6WCWGIdUcJS9PpcPPAT3
X-Gm-Gg: AZFdTZdRdIJOlgYjIrRn8UTlqPfRO/WRfECqvSwD5AyhIbnDgBP11w6LcFDuSNAwp2N
	2oGZWWXiJ3ARgNIP+um0/XDjN0FKrWg1OqWVq7Sz2V669x+Da0/kGx/58IdRX7+c2xOObJW99EW
	UI4DpbdCZxDiDqsStt2unE+JhzkpMfgYmUO6kInd3Q1WvqolR52bsPvlC2rQ==
X-Received: by 2002:a05:6102:6044:b0:7d2:7266:2c7e with SMTP id ada2fe7eead31-7d7393c48f0mr18409429137.6.1796058558403;
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
X-Received: by 2002:a05:6102:6044:b0:7d2:7266:2c7e with SMTP id
 ada2fe7eead31-7d7393c48f0mr18409385137.6.1796058557964; Mon, 30 Nov 2026
 09:09:17 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5129504.GXAFRqVoOG@rafael.j.wysocki> <2294698.irdbgypaU6@rafael.j.wysocki>
In-Reply-To: <2294698.irdbgypaU6@rafael.j.wysocki>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:09:05 +0100
X-Gm-Features: Aa3M54qWsuDeTzDMIDMPK9nC8_01CmYqCSgo5wz2NR3bug9qxOn-PREfdY87hYU
Message-ID: <CAPx+jO9WE-knwyG0REm76Pg4irjAbOxLv5t7tQQn4f8wSxe6rA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] PM: runtime: Drop redundant last_busy update from rpm_resume()
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Alan Stern <stern@rowland.harvard.edu>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0dadbf cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8
 a=oS2SSIKPgk008GC4S_YA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: Omd3BruZfIkduSrjivlkLPhzUoAD_7Of
X-Proofpoint-ORIG-GUID: Omd3BruZfIkduSrjivlkLPhzUoAD_7Of
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX7KXylCmV9lVy
 LmZneLGoEqJvMPrN8UYPRyRQ9U9oExvtvtfmd8GiewcBaBPaH/Rzd+xvp+unHGWwt8t1twTBO7G
 5DcZaSlb6ysT8ic9r6anTcjwp1q/OF8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX49kjvGjAADnK
 FxfLX2obuNfC7VhniJeDt+lNFP2oH/zHmSc9WAr+9B6mSLor0k91i9GJjGWbs7V0z3vfsNocfGk
 BTVsAyJMutM3+dJPPvxJge3dRolr07Bz+jU6+ZdLR3sXTRHo6oh0RP0aUaqw70b5zt4GC0XSyYq
 u1sencsGQr+KfSuBjsSN11tymMTSWJudusQDJCZ+QkftriG6nAkNQQtHVOCShEG77rYggITOGKd
 fZxwrn/OKUEmYyrdcMuSJhzaRpPMCEv6rqtXyXpoiELKHU20PN1a7+AxAfAevmgTSHTVmCkMx75
 gSO+yTkSbQhFYD1/xdWyVsb2O05cYm+7q/I+oYMi5DO9ufw6Vep0FHJdNV/hrsq4ocB48jRDQup
 gaQC/QB3SLWfunTzvgntIw/Y3KDY/3z94FMJM96pv/Yzz922qGw1v0KpWFACJyCm+KpMYi00ziz
 IJMxDQXCksRICQqakiA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300068

On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@kernel.or=
g> wrote:
>
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
>
> Since rpm_idle() updates the last_busy timestamp of the device
> unconditionally and rpm_resume() calls it after resuming the
> device successfully, the direct last_busy update after changing
> the runtime PM status of the device to RPM_ACTIVE is redundant.
>
> Drop it.
>
> No intentional functional impact.
>
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>
> Applies on top of
>
> https://lore.kernel.org/linux-pm/4779892.LvFx2qVVIh@rafael.j.wysocki/
>
> ---
>  drivers/base/power/runtime.c |    1 -
>  1 file changed, 1 deletion(-)
>
> --- a/drivers/base/power/runtime.c
> +++ b/drivers/base/power/runtime.c
> @@ -1004,7 +1004,6 @@ static int rpm_resume(struct device *dev
>         } else {
>   no_callback:
>                 __update_runtime_status(dev, RPM_ACTIVE);
> -               pm_runtime_mark_last_busy(dev);
>                 if (parent)
>                         atomic_inc(&parent->power.child_count);
>         }
>
>
>
