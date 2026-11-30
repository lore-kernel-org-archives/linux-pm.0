Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058507;
	b=Bzda1BAva/2+oWfgzNPQUDvqQlJNWj24RKV9ULBGXhDMQhTsNB7jpJjknBTn4/x4LGEI
	 lDBBJN1PaIFJZbPE28m6cZm3O78HnR3ZfduvQ4eBYmTc7ngRiJNXTsCPA6dXCN5b9Qxgh
	 fRdkVMd2jbb+IihCIdSnZ6nQ7nYcMLH3HJeeccMPBD5xJqODnpwgoq7EqLmPLmxa//a78
	 9hv9jVeZAnu6i71r4jSlQIgLmYN0wq7RZ9KVuXfxTJxvz5x2iuddDIMblDKjun6ywZaL/
	 BFb0Ukmi1ycP9CbRtNVr1k8SL/a5YhwXWX2iAQGEUJk8mTBwbBbGQGbNk2wrziS0Y/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=;
	b=w3cnMvZPVmV1DDiuS4hsLw3b9QWVL6DKBXXbTh6tKGT4IoNzVT8PCsmhRKe7scQAg5Y1
	 cL2A+AmukfDgBzn3cR3csdCwC/N52jXEe0ZvbY0qqOblq/mMEHDU0wvwHiwmZq6VWCSFr
	 yvZiStW0sM+/2TblNCZoqJoX9BCurYG1YhNFRTIJTuFjzHlsvJ0WdJnq8KKbUcHZj2Bsj
	 AaqGdy0kMXsgihyhjXyZXj8HTub1CWg9UYBBVcC3grDwTJomoQESHXd0xKGvVBDVm93+5
	 GcdmyeLklbx6XBIXqjbVFdfz3gSvPANGCohkjLHBgAQUvzoG6J4Yy4I4mJHOrExpQVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ho/P+q5U";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Z/RkGg4p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C84606A31C
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 17:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C84606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ho/P+q5U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z/RkGg4p
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkC1c2837194
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 17:08:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=; b=Ho/P+q5U5AXcS1sW
	yacZ2x16psgxu2PR5aldjhK91QzUcsAmfZVcI9nl7iDBpvJb7Tp1g+hbL4nNyIUh
	m5gtq/4ZYlqKTB83DQ60nSGPAYNBFicj9hfZmT6liiiKnJRDBeope4/Ds2QxL8GU
	U34qkXQVrSjUPLDZrBT95eDauSh5bl9lKladog/w3iAI5vuGwOeyi4m7tN/nE/tM
	fORWvKClz/Lq21j8JHa+iw6+cjzydXxkZJyLRahhhkTRGYKhN4FCrX7sQlQtAOkd
	k9Tq35xQonMwSpTZuozCh6PmJbNdO8lwfrANQFcfKXFxSJ3w31MVZzSGnwbABvE3
	RPvl+A==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477jg1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 17:08:21 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc4149b885so7054231137.2
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 09:08:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058501; cv=none;
        d=google.com; s=arc-20260327;
        b=TVubQqpGWbyJUcL/TBOtcF9U6yBTEpv+ydBey6CZCKpy4BasZrCQ4LaJs10pvQ71Sl
         fG3QDw3YOBQla+dRBeeBowabc7G/hXkanDoYvxcxlK6QQiCbWaJk6PiZc7ZPooko28hw
         phuPFOEyrm+TautWkLwvmUABVJOQBT3k5H/Mnqvd48PsgbiFN/O8r+rM2fnkGfbW5Cfh
         EmXoc7dcKURHuW6OVh7muHuCfkAuB6gEld0Pgy2sL5L9qcEN8zC1BKBLYdjiGpYTZKVW
         YF3Um5fewpI8bRGzHEcUgE76svKDsaP3t2df6arOLmLSNvB/Re0BP+QOOuo+IhYP9avY
         iuqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=;
        fh=44BouVJQ4psyHsRW0QXddT0in/wfU/bSjEUm41tADCs=;
        b=KOGP5xxqjRPvTTEoP/0jWE+VqUn8KgCLu2lvy2fwil/ld+3SXAJfi66fVmirRyya33
         2QN1ZSM4wS+oOTOvWUExtG/Qj6HRoIludUhb2OJUQjliVAQ0+iGkWcoaQ2cbVOMOU+Kj
         Sg8t0jRmQ0ht5zT64cQXUDaQ5i1/hcc6AR1f9MHkBAZLJVNwPF3Swd/oONKvSz7TaaNQ
         Enbi9cAjppHFS875B8Z9t9W24lZvuKY13C3rYv0XsYr+D4eNztSJP7G1NJT/jh9x8QI7
         iF3v5flztWwVCZ3T4DkD6tFz7YmsBEHn93m/cjkvSuOUaHsxTLJpyKxGXTzaxHqfDJY9
         SpJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796058501; x=1796663301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=;
        b=Z/RkGg4pGvgehWMXfPtUuZjyYIFLCU8zcd5iXJhx1CTn7JYq9BFu7Yms/kPZ3wY3h0
         hxIFTsMZ0vcpS2lySxcM+ttnEsNZG1xBV+yi4NnsptdIvl4DBI1ElzenSypaAvy/Ky/q
         pQx5IPXOV5Z+3pA0MCNd3AQPdQ0eih0a8PE6bN12qoDEa9wGyGimCRVQT+BnqkT57o6v
         fg91CxXAN/LWF8EPo5CqekejYbJ7E0aUDagpTiD4Os6MNRNJNhW3zD0of7qcQEI9RrlV
         4a3uZqDahxnzJbD0/Z3jL7se1JephK5/Q4V6/K1AyTYXbv0yLZ/BjvbTUhBW6XX0kF4U
         BpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058501; x=1796663301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqjqwd0qU64YVibbFpwfMsTxmFSqjWI2dy2pmij/kWw=;
        b=rNUxbKX8OtosQd6kpPv/Q4sjsAUjOBINt6VOZ7dYi14aFykt7v+jfZzxVLOz4E24/c
         D8I/GIOnAtI2nC9BPO33sLZz9/iHo8n56jNv6A1LPGyu3wLg2VM0/vQQxPvJE0lz+YzN
         MvUfNgc+uBdyDr7Dv1j/wYcbDprqHvMejhhmUNu8Pcz5DacHN2y+oRDIW0F+YOXLWRCB
         hQBqMExQ/OD5rnmQP4JP48EhABL9CAHq60IleGzb+tF2adit1Niup6Gzf14LmahN0dTM
         knZEmh6weqQ3QQ7+dUGKM8VFxvnfPulfabzMVz2AQ0ALmu4TKOKUUSl8q1oHDdIZZVdw
         PPpw==
X-Gm-Message-State: APuU4Z9kzyyuGI5w8J3uYuV/AcW5BwCuh2HEjfBVDbutcqmlZkvSG6sA
	GGVxZ4XHbu0zHcprBjHfxtcmzOzW/j9keF9u2/nwBod5R8lka78AzRpxXWn0DZfh+Ct+fFTv9n1
	cER76tSnP7S1yEr5IYnXu9qyP46mGL+bQsgwHDUODxwnjH7j5k7F659tLT1ANG7c1ErhVfmZasK
	zYlNwmR/ptgMPPpkN5J20uv8GA3eU6FR8HijOI
X-Gm-Gg: AZFdTZeE6rS21+Uo4pvaj1zmjN+LzfmW3Ul0VnvoMoLk9Mo/WAmpW2SWCjenxOOSu+l
	XvBtifDYT+FeviEULMOH6PjZ/rIWB7rv+d6boUbANWofHdriUEPe73eDhfyuVzSeJ0ppWHXBUtc
	uSiPLjOBsOOECe+LBs8K7ftXNKgGZZAhHGWJ/OlYGvVgcpy6FyycwSIhs5/w==
X-Received: by 2002:a05:6102:508a:b0:7cc:1967:5e3a with SMTP id ada2fe7eead31-7d7395d0df6mr21101795137.32.1796058500936;
        Mon, 30 Nov 2026 09:08:20 -0800 (PST)
X-Received: by 2002:a05:6102:508a:b0:7cc:1967:5e3a with SMTP id
 ada2fe7eead31-7d7395d0df6mr21101739137.32.1796058500395; Mon, 30 Nov 2026
 09:08:20 -0800 (PST)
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
Date: Mon, 30 Nov 2026 18:08:07 +0100
X-Gm-Features: Aa3M54rB4CNs4YgI9XN4zLuxDnUPi0PrVpS0JjFHO1N2Z3lBLwv-AHT-qWJFjlQ
Message-ID: <CAPx+jO9=yQqQJ0BA-Yu6iNDqN0+b+NY1x18aJJ6VL3z9fYrKuw@mail.gmail.com>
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
X-Proofpoint-ORIG-GUID: ivvpYdvxKnEuqTIq0XstDXmLXp8qxipa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX8Lb34330S4WD
 gBbnXfwU2H73Kp7HkHBRktJwAIFeppbassTk/jv6eEYVDfDdg/soFHmSpA2jHfLL1ZE0yX0ikJF
 AGSJADse0y4sOGTxMTivWFrwRcrbISA=
X-Proofpoint-GUID: ivvpYdvxKnEuqTIq0XstDXmLXp8qxipa
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0dad85 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8
 a=FB5QsY2Ptri3iVVQjBYA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OCBTYWx0ZWRfX92e2PJDyDv9S
 kfBhzZSF6ZPxXajHC8DRXjHZKlGrP2lZQ7mEMiuEvEcXNX8FTbqTwGTkbXx84m2WIgwDZaHb//l
 VeGlxStSmXNmVemM4BtU+tiPxpwaAnU8is8UL36W6KKVkiaCB+2MBaTI4nFkVF4NMDwuSqjWj7U
 mncrc9guq2K9kPM+JryCjDEhC5xJStbX5uG03nFA0UBk57n7dsWUV0r9AeuMchqdicmczGo9BKG
 y3uN/AycBRpdLAM/NFVDTDst1k7O/0jW10ANlDjJ8/LZiduHBNPYqYVegHua4Dzq1p+dxBM7oPo
 lBsAp704OrWpWLxstjawLJx1r/LDZWVWgemog6MrTOEpcoQBS8IoJUcQUaVklM4IyoHGEozIKFx
 Z1UM2IHCoytuLzsPdsjix/wazM5RfU7SqhjbystzkxSI+6IzzeeBWDnTwmhRjNYcaTF3EC6rAnT
 9Z0MNaKUrdXTXE1YAAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300068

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

While I in principle agree with the change, I am slightly worried
about users that call pm_runtime_resume() and who call pm_runtime_get*
quite soon after. I can tell if this is a common behaviour, but I am
sure I have seen something like that. Did you check?

Anyway, for these cases we may end up doing an unnecessary round of
suspend/resume of the device. Maybe not a big deal, but something that
could have a negative impact on probing/boot.

>
> Note that if the device is prevented from suspending when rpm_idle() is
> called, the overhead of calling rpm_idle() boils down to checking that
> the device in fact cannot be suspended, so it should not be significant.
>
> Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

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
