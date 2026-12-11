Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003129;
	b=UrNlA6wEZ0A3NQaC3rfspoojZuVVrxeUAvzJLQq0xxtNswjlB0LyLBAeUCJKU7FhTOP0
	 /K8J8Ey8+/RBcO22S00myDCjDOoGoNZK6CCmlIoci+KdV8Ov6nykgoF2FgHH0l83oQlEd
	 0WodY8RCIRzxV9X/bisHyGgzEHPt4yLWve9Mn2ri8umiaWnSjvHxs+03Gv0kOFwtPeGnn
	 Ei5XJQnQhFdzM2DkqAe+ZPDFWMfbo7RVUuKye3u1o3ICBrfpYNZqv2B/25ZEhjUJ2yh6K
	 Kad/jxwVsFn208X69F3NnNf+WeT89+J/kV2M7FuIHVuKX6hquBKRequxAmAF+UXUQGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003129;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
	b=nBJQDRO4PNwrGQ5NFcCO3VVo4C22Yt6tKWX0eMwaEHjMPDAetaMtWyW2aL7MyD/UeuQk
	 YD/5W1YyXvPFzQj58+PMLrnOHIG2zVICg5IBJl0fErV74lRCBaESbU7R0wAmFJ9nh3215
	 XRJJx2EeoRGZHkY935XlTKl/eAe56wjwWJs9ZOK7JRfffjPOBwB/gkeRIEz5DHzCXO2kf
	 advAgiBEUtfZpArD6N0IqIn6fXRMU3xmlddPYZv9b4AJUz1gkqn/HIpNl32lWw+GK3Nrr
	 NVtS0tC0TCINEQrCd0XPIEd2SdoY2B2uxDtvH+ZiUw9uGUIvMDA6CaGGxjxrBNLLZhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO9GgVf6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF088606A335
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF088606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g2dReoj1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO9GgVf6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvX5D140922
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:32:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=; b=g2dReoj1zxCfTtx+
	0Fx9LxaQTFo039+xHEBnbhCyNbbj2ALhsiE8yVSMH4Fj4LHLCKf5RbJ7YCo7Ji4k
	gfp39ZBe3srgkj23P9ryKb409xoF6g2h7lIDsFCFu9rjrZo7sjJyPn0aAwt/FDCN
	QKAN1ZN08//vPdWgxI6SNb3j6piZ0GGtHRN4hpynQ0VcKf/XqJKo9afXwV0nsFjQ
	0jPIF74vXvIUgZXFWhJJi7dEVCbOyLPzAHTAe6nNYfUc0vJirSuo0Hu2Af94r7FB
	ov4Tovx09+qN3KvDaJW5FC/bm7DSqbaPKCCzM54rnWJnmCaGVZLctKcQQ/q5u1Xw
	fsql+Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbv2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:32:07 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f14314e32eso8984525ad.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:32:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003127; cv=none;
        d=google.com; s=arc-20260327;
        b=LQByKPBIt+itaE2Prhvk4WZhyQ+qri8O9Fb5bDJ3Mm7Pl9WOP0hqJjG8fyg0d+I4AC
         36ZKdroHlVcUW2AbfpqxlZi+T32viflMRj5PwPX2/QLssfm3B6n1gqlqZRmm3bGvY1dY
         HmpREY2j/9S7Tc/b97vL0IEtsQ4hBlBQ+D99LZWr0KPRAwiA/1TFUU/DSCHoZCKf14zm
         FKM75U//soWw53NNXygjfGRqUXm3vsPrqqyqea2S6CDCzV1/VX5LKnAXioajkmz7GzuI
         sN3GefGZJaKiC3UTpjh4wfKm1JM7413lYH4R/YR3P0JpwuFHQtSmDmrXhXhS7C6lw3Bo
         yRqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        fh=MnH2bEI4tEXVGFXPGVpKvJnRzfCu/0wGhxyUDqcyVGI=;
        b=eh9xfAuLC0srxzTuMXf5v3DxnlcTxj70vnzvwtrbXER5APUoRMm0XVzXMFMvTEiYuu
         OXO+714fmSgzxECaRhYJ0VQMOiL3/+NVEUPiET67AoxVKnwowN6r8+fsMepEdG1B68d9
         dLLnkqGMFJC3dgQ6z92jdv7fXRWeKbeKxTtmUOGjj9hq/KDPFJjZ6Xhr4MbkR8GptSSy
         InpWsItEJ4WOkT/9uqpusrWUtYa/QsoGiJGRHrxoBXy4RToWkK1Va8KTD+w/D/Bc1sqJ
         K7AY39iUZc4V5mbTv/iy8yTDrjNIzUiYhVbyeq9TXBfgV2AK1q7tQ3dL5+x6Zp/xDV7T
         YZgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003127; x=1797607927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=gO9GgVf6PHF1XQdrseXJpFt3wCBHcX/63V4c0anXfIh52A+5uTcwU9e6qQy0fVGIEs
         6L51yTC7uMmA9bIlYrhGrKY6z7VMdOxdqzsvDdP1X4gNY0OFXJtxznIJXIxXSfUAaLi0
         JYLk0hea+Xr/rcQOA4Yse6Vp8Pd0L1vCJQZWV/UYKgaR1RitTmq4AVkbuSuA7XzlfjMG
         d7JsXwk7IhWvEhWcl2WYRDWEj/aikm7UEY9Ttq8KSV7wdtvShKBniDsmOavn/a5eW+ms
         a25fOsuWkJAo1m5HgWOxWfk0rk0lUa7HeUtoWFrVpxrjCzqwITp1CxIMKD9SM16mtBbx
         uhag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003127; x=1797607927;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ui1mCwU6ButVn0wpEVJZ+n8Gw5PUHU7WiNVnWMqys4=;
        b=I/REeMV2z7WDHwKEyvhVFUoV2Epc3s9Gy1iP0CxsFfiB+cuD8sF1IYE9Pj/sFApibB
         B910OrsbZ2cctS30gZ3CUAxPii4WhNHEQ5PDDFeq6W3mcfAjIimUHwnZ1PAi6wDLg5r8
         ZjicziOUfuYdQD+U5YvDhEGxGtBOqWr7c/W+N7tM+7W8em+EGgbCxTZQDWcTUG3ooz2E
         ix+eNkhsTtLkpY8WQPsU3eMIpSuAdagqJUVFgDXIQ3yah2pNhwoKMfTM5js+zDa+NmKY
         /M4bUpyIoOTE3aVWFm21oiR+6B5LrYwg66WNXsLSvWWCAMCKEUq8/Y/xzzLPkRnpx88t
         mM2A==
X-Forwarded-Encrypted: i=1; AL+hErERNqD/noUsJUx2B9YojIjoh7Ak+3mv6tl5Wi7hnj/in/m12w8VkJvpDDr/+5LFGJ2ylBj1lzC8Gg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF11Sq4D9zCa/UYZSkM+e358QIobq926FEcpk3cjD6aYjUN714X
	NZ//DCbeTeLbHMoK8vK7hQTCCpx58kDcHcx9/cbP07J1lGfFlOhGDTkmbO/GFUV6Z0KJDPysVVs
	94Ivv6X8r9xaSMC5hEi2vqaecgsUrvavbsZf0L5TMLtg4+Asmld2mMpaGWqd1ZQ2D+9xwvJxdll
	sq0hdggAVnF7dv5V9lY8hxZE9Pm0Xpxj2b12Kg
X-Gm-Gg: AZFdTZezppPmTrz/1ipx6jXfZ5LvXp09XmZzJuWGEhUiKvyoEEUrr8Bcfaji/e34gAF
	nsoch9cyzK2ko5rS0V1SM9oLnY8pARvWvqirXjsthrAw58rcu8pwENQVGzk5emNxoWhLLtg/ylu
	fjwN6J8V5ZAO02RW1TfULHBQBvUqwBhzBqnub3O75XQV+XhcEp1fznBFUE5I8r4aneYTrV
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id d9443c01a7336-2f47b59a41amr34560595ad.4.1797003126411;
        Fri, 11 Dec 2026 07:32:06 -0800 (PST)
X-Received: by 2002:a17:902:cf4a:b0:2e9:4175:3065 with SMTP id
 d9443c01a7336-2f47b59a41amr34559995ad.4.1797003125842; Fri, 11 Dec 2026
 07:32:05 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com> <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
In-Reply-To: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:31:54 +0100
X-Gm-Features: Aa3M54o0AHyDZKzV7xTB8re2JQy-tjE6ZCuWHLIgFxcrYzvUgzyQ99gUq9qfpQc
Message-ID: <CAPx+jO8U6-AcVDoHaWKQyXT0vNekLXWPNH3KHrkVJTxZfCRyvg@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: dB1D_ODkHVKvpplidv5HtizdfQvdpaw_
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c1777 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8 a=VwQbUJbxAAAA:8
 a=ez_H8jcoNtZoNmzgZRYA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: dB1D_ODkHVKvpplidv5HtizdfQvdpaw_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX6Jp4cewLoDpL
 fsZe2cBgpLdsUF2tc1EGO9M2ZUfbnGOcYML/PACY+uM4EWyoewnpy5SRyVbG77aKhNhbim05vAr
 3gsRmWfIDAI7xVboavQhpJFtKP2xmIiUHUt2YpOdWJcfjRyaKbgx7ysWBJwIAtUrMxOFJUaLwZX
 Th9DZrgABGV8IlZmC3nrrrK1tZvn8ZtZgyEUN7hgKbw1XPOACHRwMu4N4EY0ZQIFUj7dQy3J2XJ
 F129hvafaidIORzaSwbjy/RxBx1r04ZEbd/E/O/wEW/h9q/RykN7m17JTfDxNYH1oilwg4KPNF0
 gGqmPSecAtNPqYKXPW3OrzbjnpRSYcyqY15dyIzLWFHp3lxm4azRKMrjjeaeVgMQVSfopvdQ9+W
 X4rp0LBexOFF2kfDq7OB+gGX468hMcLRYdBoDGyZAUxY5FEmcTVzFlnALe/DGNJJUTygY7iSMUK
 ZT15MGmcRiLrk/LAAlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX6c/0PXaQKwlf
 SBDD+NQ/Xiy4etjnECAVdSpwFBEGMBFQZX7U/TuONuYeeR0Zne0Qid0E0EBtdud+CRn2Enj4hHO
 584oup96qBuTR7rz01x2rJIuSSFd9h4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

On Fri, Dec 11, 2026 at 4:05=E2=80=AFPM Neil Armstrong
<neil.armstrong@linaro.org> wrote:
>
> On 12/11/26 15:36, Ulf Hansson wrote:
> > On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
> > <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
> >>
> >> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >>
> >> When a power domain is found already powered on at probe time (typical=
ly
> >> the VPU domain left enabled by the bootloader), the driver registers t=
he
> >> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> >> meson_ee_pwrc_on(). As a result, the memory power-down bits of the dom=
ain
> >> are not touched.
> >>
> >> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> >> bootloader that enabled the VPU without waking every memory block
> >> leaves those memories powered down, and nothing in the genpd framework
> >> will wake them since pm_runtime_resume_and_get() is a no-op for an
> >> always-on domain.
> >>
> >> This is a preparatory change: a following patch drops the explicit
> >> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on t=
he
> >> power domain to power the HDMITX memory.
> >>
> >> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> >
> > This looks like a standalone improvement for the pmdomain driver that
> > I could pick up for v7.5? Please let me know if you want me to queue
> > this.
>
> Yes please queue it, and add my:
> Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks, done!
