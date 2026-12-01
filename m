Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138136;
	b=cOzrq8DLoZPgRIG7eIUNRqhHRHKP7QW+w92KFEASWZrgxL/VSTSlEZQgS0p8uUATK6ap
	 NKVP55EKadCDXNGBnFt3vLih6SE5Q+T8PCgIvOYz2nHrlk419zUo3tUaIqg36sOuXI1yR
	 RyJPeo5puGnVu9R1SLUGELN58C5zxUkYpMO3cxVsi5WDxqKqke6JQ9iRZP5+MoVzdq7wX
	 UmySeJ+25MmUF9E9RV5LvdNI8BzJtPqKSJK9BoHTYuk4aWdyCV+PxVCq/YmckEAByWrDl
	 2zNSV23me9NIkqAvotEVE3h9X3sKWWoQco9O560kBjySn/LiK4xgcnbbURMCV//fMPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=;
	b=jhsNo3llvGL+hg1tUdbtx1rSuW31yX/rl2oNEHY1lqUHXzRQJe3hSVhPiU01TkKlevwO
	 RU4qHTA1DLB4k6YYKwemcafGU3hd7vLJ/xBpd/gFptOxsPRoo7YJW8W8uh9/hsCMKXxIV
	 uBzCIkhLVJ2hv/kuwKuHSXJio3qOo9LeWFzPp0J06Kql5OjiDi5Vplb3jbjF79WQd1sx3
	 Gn5/PPrQoz6TJgiUmF5RLDI9CMRCYkc+7O74HkIzedwA+0U8OoHXj2wnDe08coa9qM9js
	 EliPUnLJhv3/1qVdqOfDBJwYOKoWxdzjq1kHSlfXb+GfYrlxVoZvrKhfcLTKc9digMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g4E3SE4D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FB3qClr4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27160606A322
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 15:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27160606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g4E3SE4D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FB3qClr4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Dn41719460
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 15:15:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=; b=g4E3SE4D+swisTRA
	5NW6HSvPorS2xDHQPXu7e+Xemz3WjS6l2Th/pLY44FKI1YYFYyEwRevF+GTQq6Bh
	JA2MHRyViR7hxoV0KZ4klPhVIgtTLyP3jSh41HVZVWibQZmKeQ3oRsxF8Na8DWHp
	Pf/F9IdShxHdQc41rFCmH4jlWswNXaRp/CPLOA7FpL1YQMeE9o0Igv/rFFqanVRK
	iFRunjsH4kiAOYJux2vVwcTMcPRhTUIXlyGVb+c8lTZ3d7S0mOweL9qakOynucjg
	+sNa5qGYPdYNzM303MvAHauUGeGBQeayBm4hV/VdA978Jw+Jye3Jh1IL0M10gckU
	xa0raQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9kcg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 15:15:34 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so98879585ad.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 07:15:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796138134; cv=none;
        d=google.com; s=arc-20260327;
        b=LRbjZcDuC8C97x/S1XuxFGOmm+rlPVfcbRsXXqM+TGuNKT1gznMQijWTthx68+4iss
         giRKzU4Mtca0gQXaKcEAPLfS+4cbZhWhF7P4WY8JBFO9QP2V+t4WurmJEs4F+0FwpXPe
         k2SgljWOGrOQMAMcMUcXV/6jo6yuqziDEIeu9hlenkpLRuCkTGFL6HL1i5m3LQqE/giJ
         Ga19/JyQXsOx530h7/d/OmH4CWLocJQamyuVcX5Ln9eqhX4dWnOC7RTpJkpuKiZ82+Gx
         yXWEcBPP0hFGXKRSPxeeEch9B9xmTuH/jfvSU0PZaxBUqFvw3+PoeBATlKEhBLTDeQX5
         Xr5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=;
        fh=44BouVJQ4psyHsRW0QXddT0in/wfU/bSjEUm41tADCs=;
        b=B4dskXOWSIqvYqIbIdKvohFUfVlPjfceoyEc+4if0Dsoe8rTQdXPB4K0pqqyam0tH3
         /+t3ULvRqQuP3Q97IaguQ14FrADqxKqdaRhC+A1nuPLs0AHFdEsD0ssRctAzwxPI9rYZ
         bNjXyUCBegNLQAAKajyoDZEivxBgBCIVFUOcozzCSX02KWj3DXF3tDw5WMDnT0hiaT6c
         wDVqpdYWkPARug20UG6seAdo3cMCsODoqBuGsaFtSiWgbNPxF0zw4VH926gZR/6MFTgR
         hC2nKbnLZYGM0RGwpkedy4db4BRe1XLCNpTl9VZSCOWxQxqPEfB5gMtxatkvHauJ/7BM
         FCFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796138134; x=1796742934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=;
        b=FB3qClr4A8CF1S6yOkfvsDUkG0xew8GVl4sJDYOE/TacABmi6kqXk6xYdK8A/ld+dH
         x4/MQKJUKNscaDZ1vCaknwkw+pSY76I3mTk/qCeq378D0f5ZUj4RE1zzRjLJOZ7NUQfr
         kpWQgRUpUGDixZFKV3iycWUps82tuYiYpKSb2byr2aaNxIuuRNXl87T8ECdTw+4x9DAl
         1+N9LJqnRNHFy6rCtGuYycfdOvzo6bRSUryP2MMZoNvx5CCRqOR31BY+A6Cp4xx0CIhf
         JU9OndAthRe7pW+5KxABldmJZikKo4zKezWkw4VX0FchI5Ttv5ljK6oqq764LfV5xTpO
         8IVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138134; x=1796742934;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfk/oDAlrpupppxTZ1RcDU682CEo+RQ6/2oAkxGeCa0=;
        b=xywY7gMiz+XXbIDp9Om4SM5s1ZkYTMBKqZnBzJ7iFlqo2u3jRfFerQTkD08CU1KDSK
         5dfB98iwnL97aLi3bC2rCe6pgCHB2rN7P/bBECh8NTSUATUiuPHQkOiOeQGPfGbAHCgI
         btLW9Hss7Uj5Qt1sBATVv/DCyytV/uzfrDV5PJIKfMZkcpC+auRx8OGMd9cKdbBowUEm
         k1Bi+Lxpbbj6T5wMU37mpS4jhjLNFl6WDbDbvLaRWYRDMccFtzeB/CBm42k7/DkKqjAo
         XPdLp9cidGJM1xC70x0Dk8UxHRijel1Qhg4ZK5LXniDgDybgHRNoCLhulQeLVMraSSXF
         /H+Q==
X-Gm-Message-State: APuU4Z9239mjNgD4w2zPrmTwR7rG4TZ/25b49Zpw7hS6dqLHbvW+GXwH
	7vZOhsrJ7Tn1WUDEKGXbKBqXb/n2looBou7Hmt35ZYwfCoRHLlgZEvYyOtg4jbx8LApVhd5cVEQ
	zIZlJlit67hyYRJ+in8jzI8v3JhvquC76GjR64JBmQkzISQAbwjNKTzxmLDuWw3ZVsch67JoIEk
	M/1A8Fg0KetuIiUEEqeFIDLSavBfkxLGcdQZkP
X-Gm-Gg: AZFdTZeey4RnwE8jBm+of6g/K4iboz2Zlgb76ywMleR3a29S7ZqfGLEf33OE3VuIb3g
	8PAfijohPpWB74/IbZZ6a58LnYa/eZBGqdrO/LfTgce0zXbib5M45Sbpm/5xfAQEhTYT5/H7Rv1
	e+9DhYEQqxumRTeWH4ORXKRYo5bZDF9R3Zf8AajsmtXbDiR3VQRkMjkPuo/g==
X-Received: by 2002:a17:903:37c4:b0:2f0:422a:222d with SMTP id d9443c01a7336-2f0422a30dbmr389825015ad.22.1796138133237;
        Tue, 01 Dec 2026 07:15:33 -0800 (PST)
X-Received: by 2002:a17:903:37c4:b0:2f0:422a:222d with SMTP id
 d9443c01a7336-2f0422a30dbmr389824315ad.22.1796138132734; Tue, 01 Dec 2026
 07:15:32 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5129504.GXAFRqVoOG@rafael.j.wysocki> <3453261.aeNJFYEL58@rafael.j.wysocki>
In-Reply-To: <3453261.aeNJFYEL58@rafael.j.wysocki>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:15:20 +0100
X-Gm-Features: Aa3M54pb3yIn7wHc-NtJX1dH93C-kWxf_Z7y2M6wyNmKznBi8PRpykGwj2HOJaY
Message-ID: <CAPx+jO8Y61kZmcEB8jsnp5-5WofptfPgHraxjdEHCR6PJK2tWQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PM: runtime: Call rpm_idle() in rpm_resume() for
 active devices
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Alan Stern <stern@rowland.harvard.edu>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: tDigLl1z9H_MYokxwJwaUk7cfkN0heId
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ee496 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8
 a=JuVN2rSL1qdiH_fXFCgA:9 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MCBTYWx0ZWRfX1/pD+6ScM4kP
 n0rOlOQTCiK56wJleasAUBPxbtU4cGSYpbM5CkKzfMtiZ+iVRDCP+ZZ78+aWnDgFBHPNihWTfKH
 nPmnEO2bwNglszgyt/6F/VQfBoVmG7BL5OFz2tRvygSy9Y56WXE5lmBmtZxGQ97w51ITvpN3YN2
 ntXPsXzMmm+JbZfLtiC2cvUtIzymJjVpLpfLOMD158rUnTyyD3KzFwl0qnRFYWaIUwmBNbuC2DM
 yg3tJohQv13QSEMtBFGHgtVuPn5LZYCx+i38JM+kuakc8QWP5ii+QJai6BpHPbuTHs07Jn2LiX1
 3QW8C4/diWRt5VkwrvDl4zbHmYF3TXoEOdbIi38um8up1TpwDdPCNBC4ZjJzL6gBoXiHeDK/s4F
 XGkPywf3u3ePUmIkM+Cyp4OXP3xJ68QYhS8VF3znMCpm3GkAdoU2RVWCUnx94dDIIBzDgKG0G3n
 EYipEIdI+JdlOV//4Qw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MCBTYWx0ZWRfX6ujps0EgzOfp
 57FggMTidb2/SkWswtIOADtkS8RpOSx3joMQopj/WnjVtes2fCwxvB12BZnZPJeaVaw1XS6nCUc
 esYwSs9rK4qQ4mOIOQKiJEpFFTNYPDQ=
X-Proofpoint-GUID: tDigLl1z9H_MYokxwJwaUk7cfkN0heId
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010060

On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@kernel.or=
g> wrote:
>
> From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
>
> If rpm_resume() actually resumes the device successfully (that is, the
> device's runtime resume callback is invoked and does not fail), it calls
> rpm_idle() to check whether or not the device really is in use and
> possibly start an autosuspend timer for it or advance its last_busy
> timestamp.  However, rpm_idle() is not called by rpm_resume() if the
> runtime PM status of the device is RPM_ACTIVE to start with, which is
> inconsistent and may be confusing.
>
> Most importantly, if no runtime PM references to the given device are
> held when rpm_resume() is about to return, skipping the rpm_idle()
> invocation means missing an opportunity to suspend the device that is
> not otherwise prevented from suspending.  If autosuspend is used by the
> device, an autosuspend timer can be expected to be started for it when
> rpm_resume() is about to return, but that will not happen if the
> device's runtime PM status is RPM_ACTIVE to start with.  The next
> opportunity to start an autosuspend timer for the device may not
> appear at any time soon.
>
> Address this by rearranging rpm_resume() to call rpm_idle() also if the
> device was already active and drop the direct last_busy update carried
> out in that case as it is not necessary any more because rpm_idle()
> updates last_busy.  Also make the rpm_resume() kerneldoc comment match
> the new code flow.
>
> Note that if the device is prevented from suspending when rpm_idle() is
> called, the overhead of calling rpm_idle() boils down to checking that
> the device in fact cannot be suspended, so it should not be significant.
>
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

Reviewed-by: Ulf Hansson <ulfh@kernel.org>

Kind regards
Uffe

> ---
>  drivers/base/power/runtime.c |   18 ++++++++----------
>  1 file changed, 8 insertions(+), 10 deletions(-)
>
> --- a/drivers/base/power/runtime.c
> +++ b/drivers/base/power/runtime.c
> @@ -833,7 +833,8 @@ static int rpm_suspend(struct device *de
>   * suspending (deferred_resume) or wait for it to finish.  If the RPM_AS=
YNC
>   * flag is set then queue a resume request; otherwise run the
>   * ->runtime_resume() callback directly.  Queue an idle notification for=
 the
> - * device if the resume succeeded.
> + * device if the resume succeeded or the device's runtime PM status was
> + * RPM_ACTIVE to start with.
>   *
>   * This function must be called under dev->power.lock with interrupts di=
sabled.
>   */
> @@ -872,14 +873,8 @@ static int rpm_resume(struct device *dev
>                 pm_runtime_deactivate_timer(dev);
>
>         if (dev->power.runtime_status =3D=3D RPM_ACTIVE) {
> -               /*
> -                * The attempt to resume the device means that it is need=
ed for
> -                * something, so update its last_busy timestamp as in the=
 case
> -                * in which it actually resumes below.
> -                */
> -               pm_runtime_mark_last_busy(dev);
>                 retval =3D 1;
> -               goto out;
> +               goto success;
>         }
>
>         if (dev->power.runtime_status =3D=3D RPM_RESUMING ||
> @@ -1009,8 +1004,11 @@ static int rpm_resume(struct device *dev
>         }
>         wake_up_all(&dev->power.wait_queue);
>
> -       if (retval >=3D 0)
> -               rpm_idle(dev, RPM_ASYNC);
> +       if (retval < 0)
> +               goto out;
> +
> + success:
> +       rpm_idle(dev, RPM_ASYNC);
>
>   out:
>         if (parent && !dev->power.irq_safe) {
>
>
>
