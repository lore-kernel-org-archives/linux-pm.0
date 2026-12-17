Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797507436;
	b=OkR4g2iyYg1hZjpW4ChURoM45hBJoUmRAGEENextZB+xksyXsVMvfB0M0wuNt61pG4oH
	 1UW4Pjs4Gv/YWvkqi8tcitH/Xmru/6V2C+K+PZ4Iag/mxOQ3RWsUViY/GlZkwYmGrZtXp
	 8hlR5lgp8xgQPZTxmhkR2usHACyIilm7V9nzPupV8RhU1/7tnj5jsE5Kmh4Ixv5AF7cd/
	 Ub0We2DaINLlWfvkW9ittzlnvZrjM60Cc8VHUZGiCDNpQQz0P5UbPE6xIkxaSUcOn/nhv
	 5gIoxW6rTDvolh8F7a9NuvJSimY984bLXTPrcnOGz2pHA+S9ai+6U55VVEKh7sQau+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507436;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
	b=Bsp2GNEyv0U1Sgr05Hj1QlvB/PRmdg442BATKAS8EJh8ol2pILnzQdG3gdWkoa8JbkXg
	 GAoFNYnBPOG1/BdJYaAWA4KfTrZmWjcQLBcmkM2c5qzz6PgOE22y9mljaWHCeL3m6hYe3
	 jCXv5mSyKzjwnqkCLFF8YQOHOmat3PDmagWLR+twPi0KCA4DJ+l80EDMm7j+g0DI6Ftet
	 mVNEnbgZfslLugxtKhSgaBW1U1/ubUd4OY2/+DS87lkgT+pZsok7bAohWd3AFgxum8GVP
	 UlO45wqUhtsetp/1tx3OXN9BdKMI3kHI9A7cEqz2ylI84ei6igPS2cBxL/cUJ0rnF8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SNXZuPXO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZFfk859k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746E1606A329
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746E1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SNXZuPXO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZFfk859k
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWEN1937717
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=; b=SNXZuPXOzjXKYnit
	8Ze1J/c6hEWkhV16kUV+ce7wiZujG+lz6tg86zeosZzPCAJTDwOugzRx27aPkt1B
	Ps7eMrn6E1hsFvxJFZQ5QCpxDr/5p6tEm33lLOvHbAbRuYKfJI4jGFYHkBGbu2E4
	2CRIaIiVibWBHP6rvDqjKe4QOQZUpKIY9CbL/zeKLWqNMDvPRKu8bco4XJJtBbaN
	LRs/XlEJxOPbuccCD9lOh0Noyy0E/0bFArIzYdNB66vdRCFWa3NKmnl+FgSvk3UR
	WO8bix4MhG0hJoVCkSJwoFNrtsy0rCBwP99TkD48cLzNGIoEGZyvSvGaCmCe4QIj
	9F3Uow==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsd22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 11:37:15 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1b324c797so409241a12.2
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 03:37:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507434; cv=none;
        d=google.com; s=arc-20260327;
        b=CFwe+pBCCTNZkZjal9jPUnWEWriQm7wSKrNUKiKaQDOfPmatbMMBFCxEEfP8O39I64
         tLTE4PZ+CKV9a8yVhLSYSfuZO1VdJ/S/DsKYtewmqLJ8ynOgmmwvlmvwgXbShi22w8W+
         /28Yp/jCuKIuvpUF9BV6OE0uxmgaeVsO6AhFybCs/ilRLe+kQoY9HrfRxU52dtFZWqft
         nEs98ERfMfj4xM61YAPUJUcEVLG8oUO4AML7HIVydivnOfNWoA3/eBeCMPkMwJi+/l+G
         O9cW4tRYnn1mDFqIQIaRIFS1KXWoY8EBdSEqwwxDo9ROwX7vpO7LaRFcTutXXpR8PDuO
         2K6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
        fh=u94yfBD+zJMTPayOsk1CYoUkZ4O7eoDEKOsPjgx96MU=;
        b=nC6ha9xmyOoPeyAsqtejx9fp/FLFy/KfV9V572yLkMeJcUjY61YlS3JkaIDK3s8bMI
         O/+ytK3xusCBNj2WNCvyn3LnVCRuSv5UJKfAsdQhnPHUqgFi5/zkiebc/umjeSJe9vSY
         pxh8FvRjQOL3pAiWtpOg6cQDTCqSxcUOsR6Fg/dhtvJfz39bp6op3a/6LMTb8gQRHn3T
         UwzXQmHz/zp7uu6DJOIBEz3OJ2KPZGWdZgd3kmh8hgdh6BbMzsHXc4U/yi3IBh8AS5lp
         esgZS8N1BNholo9SGmSrtQqLwlIjwJlFI2nLXQr1tarWSdPmVbABJKPDSmm8M8AlNo0X
         sWCA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507434; x=1798112234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
        b=ZFfk859k33ERfDQnm36J7C+sHDUZe3Ykz8RgDocTiycnl/G1Q/EvNluhalfDQYvVYQ
         zMDOk9W4FbZLjWR/2vcMcyv3Ew5ULJ6n/m586eQ7GPF54VjI3vfDWGdEZeAb4qbV4VZS
         PrgeAAp4++7isA8l27nQybIGwqwhvK61iWRbSut3V2WYWL8vnEr8g5BRMzSMTrcGnQ+X
         LYg0yrmOpKftOhfdGsWULhjn1jYs8axcksByPWkAcQt++gZ+mX+B0UFqrjTYTfc8hKvy
         vwqqIotqwUi+qs14NVe2y0GA4oswMl+1ojp+7yGySxb2wzumeHfyYk/fTAbpBTEKEAR+
         07aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507434; x=1798112234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
        b=dmGYKUWOfrtIwCUnTnm9OqzUFYfoWgWUxhs0sbsFAu3tVxixWFb8glo1t5e+wr9JHD
         HUVMDrAdxsr5cwCjdar3ZIgEDP4ogcpN1X274sFEDE4LNfVTOVK3KJjsd7/DU7zJk2RP
         IwrWfCEOpr/Nps4H9FWfYP50WbMMbDIX1zpHR5vAecmomnN8laHBKsvg7NvuP17ZZ1jt
         D4vGB/ZAPJP099+YzzWrQRnCv/iRPBwC0YAAcrjPXX8COVOD9z2789qLKWA46jjVfB6J
         ciQjhyksih7vYwyHzUdN3cC5CDB0qIhAuntFVk5zGtVNiF8HXiKN3VifhI5ezJqKjuVG
         w4AA==
X-Forwarded-Encrypted: i=1; AL+hErEt9s8rflgiK87agOQUBjJfJos+s5qMV/TFBn4HlpJv05MH3NKGxZwc0f7JDQmGaqgVj9oIMu5aSA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFLA0mljeX8lYSnrFVyDYE92Egil9JRY1Z1zNE2Ac+1lk7/PKSJ
	bNM62DtwW6d+6jqnKKz+8RaDLHKHe2iGuraaFodY82J/Crcj06fO0Nf2GQ6NY486BFjlyo5nJ0S
	njUWKxz7xSfAfWl/CDiKI2CgqagSAADSkhdK8X6JPMuelWu/ZvSWmnPFUegORl96Qm9/sHdy/cb
	HEXVoOYRFyYzQKymBdzspQREoTh9EDx5ZdVecF
X-Gm-Gg: AZFdTZe07EbcPXDmJn0LESCQhpQN+wzle0IcmfmZySSBKt87JdgO5WZnGn9qSljQPSj
	+sXGHG7VUFl9xTKY8jskcLWiWEjbWZJLxa5P9caku1nsLAfrnr8LMOx71j0HmEtqkGvOTB+y9Ni
	UTH7bQ8AkBO7uK9g3m0veXzTXFCWcYUaEzxbx5pkgdLuFTxJpJAn7zZIo81277TSxdzC0M
X-Received: by 2002:a05:6a20:a11e:b0:41d:d0db:93d5 with SMTP id adf61e73a8af0-429e8aa9dc9mr1732529637.26.1797507433950;
        Thu, 17 Dec 2026 03:37:13 -0800 (PST)
X-Received: by 2002:a05:6a20:a11e:b0:41d:d0db:93d5 with SMTP id
 adf61e73a8af0-429e8aa9dc9mr1732509637.26.1797507433467; Thu, 17 Dec 2026
 03:37:13 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
In-Reply-To: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:01 +0100
X-Gm-Features: Aa3M54ou_wxxIwannwxF0Gjk6RlRHOGo7xVDGSoadUAa6q-SY3Vjed3FV33dchk
Message-ID: <CAPx+jO8zn6CEEgEaXxaQxLBCUNinoZrYXY+ZunQWcc49YinkTQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA memory
To: Daniel Drake <ddrake@baylibre.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23c96b cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=NEAV23lmAAAA:8 a=IpJZQVW2AAAA:8
 a=XjRdsQIvNCU-o9djGD8A:9 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-ORIG-GUID: AMgEILLE4G5mDd7Oi0D3o8sGF2GyeTqR
X-Proofpoint-GUID: AMgEILLE4G5mDd7Oi0D3o8sGF2GyeTqR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXz2HkUsdioL7M
 nmSasKSbR35UkA/PRs45DAVhgMo3hf4jm14utc5qhdgJqI8v57AczOeETKH4c1D877p6VXx6hit
 tAGdHBn5FxzS4vyUQ02clhoWzZrOvZ4FnkCplVrhv6QcwXq7LbRjCUBNgrTbgEmAOwyLtNwr8c0
 oALxx/j2vffjXLxMQDo7Foyox6PGuO/D9sjVs3hHzLlstYIKoOEMCjpLgK9lYKqeLzoiwb0WBhW
 m/vC823xd+p8ozroH7+Zild3cz7cIg8gqJsUNdE4w3Ly8P97TXGklKcqIstoXU4kF5212ZHXtTf
 CSDZqBnzdbNX6ZnWAALEYwPIzjoUimYJOIkmVr0mcA1JowvluGOngaec1Cf4ntfGJxlvZMCVk80
 cTJVhJgGipABoIKcQjNPO+aONL1pGaSIXENFoZ0H5VkrKMurtyg9BwaNPTf+Ra7P4H3qApYtKW1
 y7uJaYVmLP2KI0ryj2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfXxJf+BzOnDJL1
 9JZFitLrwChHni4EyOvJuIn/QQrgQYsZTaTnKArRuzN7fZF2JQFUabCmSrlku609g+7y5e5bbQi
 KXrQW7qWp7+IutXsw0gitzRl/ZembJw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170046

On Thu, Dec 3, 2026 at 10:46=E2=80=AFPM Daniel Drake <ddrake@baylibre.com> =
wrote:
>
> With only the lower 8 bits of the HHI_NANOQ_MEM_PD registers being used
> to control NPU SRAM power, most of the SRAM was left powered down, and
> jobs on the NPU would never complete.
>
> Assign all 32 bits here, matching the khadas-vims-5.15.y vendor kernel,
> and also matching G12A since commit b131329b9bfb ("pmdomain: amlogic:
> Fix mask for the second NNA mem PD domain"). NPU jobs on the Khadas
> VIM3L can now run to completion.
>
> Link: https://github.com/khadas/linux/commit/26880f8932f5a03fce5481ddda29=
b2ec7ef45c1d
> Signed-off-by: Daniel Drake <ddrake@baylibre.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/pmdomain/amlogic/meson-ee-pwrc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/=
amlogic/meson-ee-pwrc.c
> index 338f70d77bf0..7560603cab4c 100644
> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> @@ -199,8 +199,8 @@ static const struct meson_ee_pwrc_mem_domain sm1_pwrc=
_mem_vpu[] =3D {
>  };
>
>  static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_nna[] =3D {
> -       { HHI_NANOQ_MEM_PD_REG0, 0xff },
> -       { HHI_NANOQ_MEM_PD_REG1, 0xff },
> +       { HHI_NANOQ_MEM_PD_REG0, GENMASK(31, 0) },
> +       { HHI_NANOQ_MEM_PD_REG1, GENMASK(31, 0) },
>  };
>
>  static const struct meson_ee_pwrc_mem_domain sm1_pwrc_mem_usb[] =3D {
>
> ---
> base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> change-id: 20261203-vim3l-npu-pmdomain-dd27e997791b
>
> Best regards,
> --
> Daniel Drake <ddrake@baylibre.com>
>
