Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796494190;
	b=V9Rl1v1r0HOiz2Fh80kwyNQlAVAMIvCNsQdYIfmmr3ZfEUzYQgIqwAicn1QNoplhOVQU
	 ZNZ+GiuT7zhSDMbjGEKM8O1X8SkjuEODBRNdAyypmb6gTNN7pPqNKVFFU3dj43iXol+KM
	 AanOamDB26r5xL25RJ1mENnERPJpK1kq7/NOJE7FRJeEbLjGoMDQFCrkBfEJMaxo5YLug
	 77XVIqoXN5HmiEOM5w45hNjkLXWeL9GhYEqHylDrOCVFfkDa4qTsuDBX3Gre+oq84VpmD
	 +3Vxt5OpVbhNQE9XekIY/Zznbk4fhGMRR/Q/si5/BMSGiDhGUk3MDk/2tYiZytv+sNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796494190;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=8ymEc9WFQZuKXTeTGgWlkYd55XftlYa8zAl2iCU22n0=;
	b=gWk3lL8NciFKgx/Imnvhod3i0sopgnJAiR9InV+FZElPyX1PT6A4v6cI3Xim2MVeUuh0
	 3SXPRefxoBCXRbYwi9gtSSLNaQOJsaozcu831CsxqrBc56GJDf5S8+UdU7pYQMcKvE/tl
	 gHpRbk+6MCPUo9EbgwA6NGMr76vSGWWo/fwaSKzqXqksduGfy2Ho2fzE1ncciojb6ymBi
	 mj4FD+nECqrvi7F8zYXM7lyleQVep0BNT5YW77Y57h72AliI/bDgOvfdMW8Dvc4et0vIs
	 idcIYu2eXIsPb8pl0m21xX9BDT6FInCxoPeI+aVvkQoVQ0pHMwjehQg1TUA670fSovQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDB7606A31F;
	Sat,  5 Dec 2026 18:09:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED311F00A07;
	Sat,  5 Dec 2026 18:09:50 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 9A76718205E; Sat, 05 Dec 2026 19:09:48 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 =?utf-8?q?Alexandru_Andrie=C8=99?= <alex.andries.aa@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261119-upstream-qcom-battmgr-fixes-v1-v1-0-ca83700c08c1@gmail.com>
References: <20261119-upstream-qcom-battmgr-fixes-v1-v1-0-ca83700c08c1@gmail.com>
Subject: Re: (subset) [PATCH 0/3] power: supply: qcom_battmgr: fix
 SM8350/SM8550 units, acks, and negative temp
Message-Id: <179649418861.224255.8535524055285202851.b4-ty@b4>
Date: Sat, 05 Dec 2026 19:09:48 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Thu, 19 Nov 2026 00:16:49 +0100, Alexandru Andrieș wrote:
> Fix three issues in qcom_battmgr encountered while bringing up PMIC GLINK
> battery reporting on a Xiaomi MIX 4 (xiaomi-odin, SM8350):
> 
> 1. Set battmgr->unit to QCOM_BATTMGR_UNIT_mAh on SM8350 and SM8550 so
>    charge_full and charge_full_design stop returning -ENODATA.
> 2. Complete &battmgr->ack on invalid payload length errors in both
>    callbacks so callers receive -ENODATA immediately instead of stalling
>    for 1s with -ETIMEDOUT and aborting power_supply_uevent().
> 3. Change status.temperature and qcom_battmgr_sc8280xp_convert_temp() to
>    int and cast SM8350 BATT_TEMP values to s32 before dividing by 10 so
>    sub-zero temperatures do not wrap into large positive values.
> 
> [...]

Applied, thanks!

[2/3] power: supply: qcom_battmgr: complete ack on callback payload errors
      commit: cfbb37e60332cc8e47f13f0c63de4c0243874540
[3/3] power: supply: qcom_battmgr: fix negative temperature values
      commit: 1deea85dbbee9604bb17297178832399c43530b8

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

