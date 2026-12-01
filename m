Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796116615;
	b=Qf+EvVJqEujuLO+HdhU007+Uy9SSfkxQbQn7n5/NyiwmFhTGtUj/pYQ3KKxfUqQkAgFh
	 dD3Tsutkx5oQIy+gIpU0Kz/4ob85WILz6cKB9ZpGyTpBh8aDKW4OrDGES+EH9Mkj9jGMT
	 MBF1S2Xni4VvpuuZ5PiTfzoURtRmgv6MuzJIdFNjvp3KLQMGWCBXyt7bu3242lcWgonAB
	 eIr5Lb3+KxMl6/dclc41Y+Uy6rZd7dRzBpbfC5F3Dlrp4nyvMSsFXd4buskNgu/M0fz6a
	 /yYJi5KfG+2oWt+qQZbgQMD632FIoX+MRHz436QgHbh81w8ybsOpwbjwXxAi+2qbkkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=;
	b=REUac6Uf6xoKrkLa9n0Xb423mn4ibdy0d4So0AtC3f1+tZO8+shQ0J3sICQfctK5nBIC
	 xPq1EDPSOmYkAyEq0wGu+oarPZXGXHfcpP7qo7P1OPyVY7Dyz8bi3h/xsQAg3YxEQ91ev
	 5SURjZQOYjAwTX58qR6k0oWD+UkM1epkW7+pJ3aOJtkEjRAWXCVnbaV26MiXsjQHxRrZq
	 RWQ8K8XIEg54JrrY9+dlM6IK4JDjkqvsDctNTTRlgoUUVV988NzvadlGrk3cijWNSeXNs
	 8XY2EtD/fRqvAoWoqlVvTNIlgVWLxLrSFUE1oRi8y//G90hVja3pBsKssMRuKd5VjtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jHSCKFdO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E6UA9pbb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F36F606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 09:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F36F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jHSCKFdO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E6UA9pbb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16nUO31232527
	for <linux-pm@vger.kernel.org>; Tue, 1 Dec 2026 09:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=; b=jHSCKFdOA+J9NjZG
	eVMNw7AHADos4hKkKf/zfYspgY6WVG5rdKKarxeWi87Jjalet4q9TVEtPbZS71bV
	LsJOF8ZBWb8UChZZqgGMJtnZGLFe4KyaTkptj5pI4s5zNUvHYzGMP2ROJHUyBr2B
	lpU6S9f+8kewyEI3pcgYNS9rzaj2BwoEHVtimTIRWxZzpvwqdCnNR0S1vRwFcNUv
	tXWiiTJYLn0JKZ02IulLWNyJ7W87MG21REZN7auGsnxOmCIz/ce+YUU7gKrNTlhd
	d80PQQzE5D4f4cw2i+VNpxuoDLx8x0oVsxYf/JyRCVisdIErxDwFQYhhQHUoKpox
	X11HVw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadgks1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 09:16:54 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a065e2933fso3850807b3a.3
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 01:16:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796116614; cv=none;
        d=google.com; s=arc-20260327;
        b=GAVlSGaH/gnbnAiMItetWxM3KHG6SYy7HeIl7EF8nRfT6oqzLOg9HljDrPDmtV79wr
         tKo72Pe0X+EcOA6N3FPVdAI0/hIJXNxFclUD54CepyhBRuHMPXakcpsNuEvsC8ynwRZH
         mX/NNMgqBcB7yjgNuXDzSNoPVzaY5bJZ8SQIOfaML9CMyVajm14UHqRcYSpmDuNeD7l/
         uzMV+VRwWxvChg9bf8C9FSkrFuP8Y+vP5L+QLQV4EJlnh8w2DMp2XFGwpiRA6JeoHhiA
         DC4Aqczi7aN2EfahbVc09UqnUR8enFRkZpk/ymbh0zysllUlD2Ha8KNM2BEMwm5X9clt
         Bo+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=;
        fh=CG1AwK0l5wIS9W42+/yEhkZAjb9JUrsv5gTq0jEKT0U=;
        b=IHICoDDKlvlXoJpcNniMLcz+XMwPzk7BZS1fZrJQ0ndO6crn46u4SVmz1qyiYXcnlU
         m4WsukdYNViLcjIUMtZQ8Dtn0KruxAL2ozy74LnprdFWAnil41pjfRTDBpkuRDzUe5NT
         HKdPW38DXXZysY+rZTAQ5XDHVGj8BuWDcWHiwh7ayes0crOkVEfsCY0sA1ugkU1ALGo5
         yvwFHGm3+BE6tggwl4TpLihLANwBMnlSMGQyrQpK04Y0zqtWqPp2X0Vo2WhRipGhJM/d
         ppc9QhCbkWg69j0MRkC84IOYFqPcqaJP5pYCge/DIn80JO9AFnd218BjgGriyIf/gsGa
         n+Rw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116614; x=1796721414; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=;
        b=E6UA9pbbqrpqsNOgos+VFIH6M3vf+SMjgJIDJorif7RcMaaoPWyeu+nYfeywZWgzk6
         yUyIsuXHAykgIxY5xcRgZsw5Zljuxshk9Sfnq+BywmfKa5nnNwyd3DBso1MkHvVgl+v3
         yZ7eIeQWwgt/8lOuhCESV/TK0azx8U238ZhWg+yHX9PBXkfJWyUYZQKYwUYdnPIfTNb4
         FwpRJmaQMM3Ohb9b7d1an2XPdpQonrwIJNwgqx6Y5oLAarzIUUZrGVyBcTQxNe7G6+VZ
         Xn5PsV0f3n5LHhv4yZm6yXKfNkK6h3v5s6xw0lIg0fymWr+kSP3PRPVm3yiP7d2SDte7
         6ezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116614; x=1796721414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NtTru+SSDfxd20UJ7bvAWTt2j/m5vwQgedkbi43fnuI=;
        b=b2CfWuoZD1lB7xVUq5hDK4NvLk5ZRs3WAPdvYvXYqm8zYl3dm0chFuz7BGi9EpRhKc
         epzXOM+TknVyKJQm0EiO0fb5eii2tD8NxD3spd0SxmLDKQsMsm4X3BPpfo+SOatMvQMz
         z/Bl5FNMh3t6b9mtmbthUsBhgNEKKzi6yS/0z1nlfUut0eJDQUgsF65hk6NeKIldCDpu
         ulhKYDEMsDs1aCdGFiOCY0mDoppU9scFwTz3vwhQQBwSlCP6wFLsXIklC99T8dEU5W4x
         MA4nWHYZX+vyK1dlgjplQses1EV66p0hauL/ab+XfGXo1rIN0estXcvvBX0UPXmETvVL
         fNRw==
X-Gm-Message-State: APuU4Z8kyeegX1OsMPCBZrm3XyL8+3Hs7iRKn2SqJFPgLPNLrfaYMpMH
	pBQaEspgLhAcdGaA3V4lzJM+oSmmcITZJnzuOcOk6Lm7qVG3fVeavlNlYwGR7l91aRSJAwkxb90
	cn+A0sz8/qsIO+3ldbnd9KIwOWyltMzMtdyGTAHSXkYKHTdQKUO9Ifpt7KfJSSonJ9AbR5KknBM
	jtHPFUKSzln0iKp+55ePgHajqMw/AWgq0+9Eo2
X-Gm-Gg: AZFdTZfI+BBEVg0L+QZ0g8avlalKZ5/KhkkSYy3ckqtkKft3E7oSkUTjyLAgh5R+IHD
	nclJVR7YwFFzVy5dB7hUXgeJYc9RI0n5tboVn0jMq8L3p2yWux8ZvrfsVrW4s+Ir7xaTrhmAOgb
	Hz7Fvj1dc3vY3kck4QzzZqbKunRrpM0a1hQWrWWkFfvq+MpCnY773u5W4acg==
X-Received: by 2002:a05:6a00:94fd:b0:89e:df2e:cebb with SMTP id d2e1a72fcca58-8c87d51ede3mr38688338b3a.59.1796116613756;
        Tue, 01 Dec 2026 01:16:53 -0800 (PST)
X-Received: by 2002:a05:6a00:94fd:b0:89e:df2e:cebb with SMTP id
 d2e1a72fcca58-8c87d51ede3mr38688317b3a.59.1796116613259; Tue, 01 Dec 2026
 01:16:53 -0800 (PST)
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
 <CAPx+jO9=yQqQJ0BA-Yu6iNDqN0+b+NY1x18aJJ6VL3z9fYrKuw@mail.gmail.com> <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com>
In-Reply-To: <CAJZ5v0hHX=Hoo2+0v6tqXaN0zwhtVQAyw0V4gGDBpbgWW_HgvA@mail.gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:16:41 +0100
X-Gm-Features: Aa3M54oA_Adh0N3SZj31XlSsQiOwjqhk9qW8wPiWhPH_TWj6JbI5NxrQ_g6-OBo
Message-ID: <CAPx+jO8optWjJzF_z_L7c2V3EWNQyZ8PJCYhzHyUd_z2VT_h2A@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] PM: runtime: Call rpm_idle() in rpm_resume() for
 active devices
To: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Cc: Linux PM <linux-pm@vger.kernel.org>,
        Brian Norris <briannorris@chromium.org>,
        Alan Stern <stern@rowland.harvard.edu>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Linux Driver Core Development <driver-core@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: -wyLBE3cWVsjD9j-QtyBSuhNu8KnWvxF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfXz7I5SlHaxe1b
 CIbl8iF+YpWWZyzrWIKIKuB33j6Lpg/jdAHKTaWUcfQzLiTZt5yjijZav4/M2XBNTaA/2IsdaJs
 5t30lOjuVvR000uX5EbdcTCEmQyWEDpN71vcm+2yvXnSsIPLZO+jMRutJbplzekMiqoYnSSjfQM
 juGCW7Xi/5t2SvR5dAqs+6L6GpiETl37KRi++8LZpncMueMq+zhdaxrxmRGk1ifci+2nuJ+dhDx
 shDt77fSG+bMfpdRZ4Jz4XkViD7MDg8XJDYJpn5/W35s1kxzOm76zZuazzuPOzV5PxzQN1rKnjW
 7f/SCYLV/iWZ2aDL2ly4YZ9JrWI1VJoBauV2wAD6vMCh2Fj1UQjAEAgaQpuxh+xEY+GsIinLVJC
 cM1BtPrBu12f5okoLchpsj9aQ73rG8xDKCHq6xU+mLJ842lrX8PXehow8hW2Magw3ybfojlMYmc
 A4wOuzT6rtRBVgyyBVQ==
X-Proofpoint-ORIG-GUID: -wyLBE3cWVsjD9j-QtyBSuhNu8KnWvxF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfXyMJv06j6xfAJ
 luAdscvKhtMrCuRETvQvVlzY8u7luAzjO/bPYth28+PQ43NyxUTf3g1G/HiqmXhCaT3o0Q1c/nz
 j4HxMcuZmyhYC0YOIUiEfx7F58gXkkk=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e9086 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QyXUC8HyAAAA:8
 a=nbYr6Wm5CaPK78Cik0YA:9 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

On Mon, Nov 30, 2026 at 6:25=E2=80=AFPM Rafael J. Wysocki (Intel)
<rafael@kernel.org> wrote:
>
> On Mon, Nov 30, 2026 at 6:08=E2=80=AFPM Ulf Hansson
> <ulf.hansson@oss.qualcomm.com> wrote:
> >
> > On Mon, Nov 30, 2026 at 4:08=E2=80=AFPM Rafael J. Wysocki <rafael@kerne=
l.org> wrote:
> > >
> > > From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
> > >
> > > If rpm_resume() actually resumes the device successfully (that is, th=
e
> > > device's runtime resume callback is invoked and does not fail), it ca=
lls
> > > rpm_idle() to check whether or not the device really is in use and
> > > possibly start an autosuspend timer for it or advance its last_busy
> > > timestamp.  However, rpm_idle() is not called by rpm_resume() if the
> > > runtime PM status of the device is RPM_ACTIVE to start with, which is
> > > inconsistent and may be confusing.
> > >
> > > Most importantly, if no runtime PM references to the given device are
> > > held when rpm_resume() is about to return, skipping the rpm_idle()
> > > invocation means missing an opportunity to suspend the device that is
> > > not otherwise prevented from suspending.  If autosuspend is used by t=
he
> > > device, an autosuspend timer can be expected to be started for it whe=
n
> > > rpm_resume() is about to return, but that will not happen if the
> > > device's runtime PM status is RPM_ACTIVE to start with.  The next
> > > opportunity to start an autosuspend timer for the device may not
> > > appear at any time soon.
> > >
> > > Address this by rearranging rpm_resume() to call rpm_idle() also if t=
he
> > > device was already active and drop the direct last_busy update carrie=
d
> > > out in that case as it is not necessary any more because rpm_idle()
> > > updates last_busy.  Also make the rpm_resume() kerneldoc comment matc=
h
> > > the new code flow.
> >
> > While I in principle agree with the change, I am slightly worried
> > about users that call pm_runtime_resume() and who call pm_runtime_get*
> > quite soon after. I can tell if this is a common behaviour, but I am
> > sure I have seen something like that. Did you check?
>
> I don't know how many of them there are, if that's what you're asking,
> but they should at least use an autosuspend delay.
>
> Also note that if the initial pm_runtime_resume() resumes the device
> and there is no autosuspend delay, it will suspend immediately even
> without this change.

Okay, honestly I didn't know this was the case.

I believe the device stayed runtime resumed until there was another
explicit request arriving to runtime suspend|idle it. In that case, I
guess the impact from this change should be rather limited.

>
> > Anyway, for these cases we may end up doing an unnecessary round of
> > suspend/resume of the device. Maybe not a big deal, but something that
> > could have a negative impact on probing/boot.
>
> If this adversely affects anyone, I'd like to understand why and help
> them to do the right thing because they are probably doing something
> super-fragile that works incidentally.
>
> To me, consistency in the core is more important than preserving the
> existing behavior to support such fragile cases.

I completely agree, but just wanted to point out the potential risk
for regressions.

[...]

Kind regards
Uffe
