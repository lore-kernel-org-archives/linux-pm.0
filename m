Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435133;
	b=E79renzOBpOq0TX2s3LHLliiYK3M+qsCgxuqEiXr4KFHukuVfOGIoy+lg1d7W/G4rQLl
	 xnaak8oS/L8q+I2YQBG67f3QPqy1NRGsFN6u/D2paKH22JEnkWUKgzZYy/1ayaUmRMK4X
	 DUgbVG7bd8M3RmfWOxtx3BUA0TT0ekKGYGkQa5c4sgWrbKQ47REvjE6uEoJ2XYlaPfSOl
	 6dOmct0bC5ZRi3GLhqC7UJaL/wGmPpwNo369LLL0hHBAuUmvs8u0zhX04imHHgZeNC/eb
	 2DFNFA44CjQOA4KWB1iD1YYbPGWbBNBUlZRBrG1RUlTjqIHvOsYusuSyvAOHmYsiw+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
	b=cv5TaT+vv68OGlZU7DxOXuYrrKMoLnHiLvsN31ELpJt+kkJWE30HcNoncTjDsgRsPFWp
	 Q2h4wpWz+vAk9vLz2A9ZVwu7+eQGbaN5GMoX6IWGMfTOZc7VbC9qEk+EOss7PBzKucMPw
	 bFvUEdRbQIHMCP9ACeL7VcAmXdy3QTOLnu87+w+ANR6KLIAES/kwCypXItpXLdOAYikNC
	 i4ME6M3soG3RyobMWFDrmwiMnjJFOfeEvwQtGHMoaPcY0wtpikigT09lBs4stqsSo7+t8
	 hrIu2acsTlzC0NxPCPH2alwVO5kFhiLN+Hklz6U9CL6SI+aXkMiUO/8fnEm5YBAhbkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="X/sl9cew";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bqa6DRoS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09838606A31D
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09838606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X/sl9cew;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bqa6DRoS
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb9CW3380568
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:32:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=; b=X/sl9cew6o+4USjT
	vEU16SDV2Nxlw/WMpMfbEjLfqNzYVhbMqrMrpKs3uJBodCRlw5F0wYMECnD753D6
	02SvcB5akXFIninftt8EnQUOuQL61Oe39TWDvFf/edLUilcOjb9a29nMqna2QSZN
	Awp9ZlRE0/B/EbIGaelH5j0+3MvRstn+mVXpw/vMxjOizRKzc0HHuaSTir/mGbl0
	INYsQIOGaZq0q27r7nfkA+8fnBwIbBfyEdsy5EoYKWzI3y6dsujA2RD8HPcG2uo3
	u9DOGPek4uwWQFQYS+OCnjUlEkRZ03+e4OKybQT7YTm4yGFLIWOlSfa68nW7SdVR
	CDXE8A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9sa4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 15:32:08 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so18753625ad.3
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 07:32:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435128; cv=none;
        d=google.com; s=arc-20260327;
        b=OLeUNyDErL8AeOyOTFbFausCphDIZvdor1D7TSdGRXZ0Nn8udrmLyj3FOLrFAuW5sx
         UIYTl+3Zr/ny9MWlPVePYOhh8jj19O5SdEneC70nBSvNwTaaaIMlIykzhiq/L8wFfIq3
         8BtjUn4HXSQIx0W4mqZrLbOR52N5tTaW1Slu2wAaDeMxaxqqGiaHUYDZDNEMgzu/ahkS
         igBkRoue/cLkEEaR9tS00vvmKoC8bV2wsFpAfwZnRqX4jKAvWE2naw6DH+1VJMDy2cRb
         gFUqZA4P4Qx6QLc8ERosq/ZxOnv7/sM+1+/YTQgRpfkCBUPn/tyg+8eJ6QlHQChR0wnB
         ALPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        fh=ylcNVbsYC78kvwYKv6Jyvh5Ua1Xpc4uag3obzWG1TYw=;
        b=AjyGAXRcrNSSi26mF8aDjEQ5TtnTJ9i9eSo9OPBGkpjZFL8ePADEhRv9buFs3cfxvV
         xgk1ec9HRs3d+BaStxWHCDEHUKlamlGmrz1pV9L7OKxq5ahj03VmyKLjyzzP3bXCD004
         4ObVYrCpd7XP7RL08oO8rLlkKuJTm5LrMyl4Dbk4Y4uiJxVapoyCYVwoIM+GDUn7seJB
         frMDr8xUvijo/kUrn153LNxbDxtNha6uxLpossch4GPbg4xIslGfg8wQR9YjLBXrWN0t
         /ZylEXSEivECSNANdHIn/22+THn6ze8ArEdHGA2f47wDbrbUcWI7V2Qdy0r1RwkUN5d0
         MVjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797435128; x=1798039928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        b=Bqa6DRoSVjVlcs9lbnvgLe4spVf4JBry5nONcdW/UfjdZ69ZbjKhE1r+Rek4wkV2Ab
         kZUvSjXN0/X9S6aWXF3GGvazseCsJIUlQeR+C4nGgc6l4WMqDwtv/zTzAVEju8EwuMRd
         SDKXRmkLu/djDO0nVIddDkZhSWZ7inxX8sFF/E8pmJV+wEBOQe0B/+Hxlq45oLE5Jdmj
         adYGp5oYRu/qOeq0ARa4ODYfdgRyT7ALdnWB0k/haX5PwxZhoukH/13fKog3wnJI0ycK
         hWU5N+KwuieffSg1/324oZhX6RiXgeNrlVcsgd5EQmAAz3gp7aOMsUXJ5ffDOigsBTll
         ZNzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435128; x=1798039928;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uhdorp9dieefMNTnifaBFp8SECmV2enEk8elxGjh7GU=;
        b=zxZJRoOVnpJKd7HvqPXVnIwquzhQ8RZ9TVizS4vLL1WG/peLX9XncpjtyS33blvCSa
         v9cJz4DgJRcnPJekJIMWFkNVRb56TA08WPnkO9Sz5t+JaQTGHiZQyB+MUw+Ie+T1PLFD
         5p+cJxpKsI05wJ00r4euauAl0/ol/NhS8RZ0LOdNEkjXUrnPAsst3PBbjAzAsBWDrk8A
         7IdZUTVfG8kB8gdgQDIoAuQbTtjxjLL0nT9dE1bTXjEIg8MN47jRCiwMMHTmQQkdTlIX
         DnYgz50vfHjZ6cOlkwY/1d5fiJ9HdUwj5GzkMFYAHog8169lOe5rl1l0osNuCbx3dt3b
         h9iA==
X-Forwarded-Encrypted: i=1; AL+hErEw53F+aCFRhxfMAWrLFt1hsynNl7EPVmLGcjKl08NOTEfNTWoCzEkNKz+EFsQZLV+QpH5XTgovqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHvRCbk1IhWgYBQXTViborUUKsJ00YKYJm3HwQQ66FT5zbrh0Zy
	8GOxCbAXCGSTh8WZzlUWsWLibLxaJSoiThhw4uV1uGDiehh3PQDJaXA7Mw+4AxtP+qGF8RpRDem
	3A+2FoRQNmiID2LAtKqFkJ4g8h7GihhV2wMuVWL0g1oa8kVEzOfimjoVunC90e6SlROGDXs8EIi
	mG76YvnwgBSzrrLoH5uil/3sTsbgBthj+HtdBi561ypNSAvJY=
X-Gm-Gg: AZFdTZeHPspCBBBN7NCaYKS1OmDmo0ftuSM22hYILj3x/+JZTS6ZYACLCWb3HIvPhXA
	Zht8092kfD6B6e+OjqM1mh2NHtoyOeIlYdvUW/dxYJs4ta2OX50n4ZVvucGVoo2y/H7Kl2VwnkW
	58wrj5GZMwIvnEjdxYTFQnMV4fjhJ9+y55YhOsJeAzQKftm+ehOUbxgZm+U89eIH7U/NWE
X-Received: by 2002:a17:903:98d:b0:2f0:21d5:7cc0 with SMTP id d9443c01a7336-2f51f23cff3mr25083005ad.41.1797435127871;
        Wed, 16 Dec 2026 07:32:07 -0800 (PST)
X-Received: by 2002:a17:903:98d:b0:2f0:21d5:7cc0 with SMTP id
 d9443c01a7336-2f51f23cff3mr25082665ad.41.1797435127382; Wed, 16 Dec 2026
 07:32:07 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
In-Reply-To: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:31:55 +0100
X-Gm-Features: Aa3M54oNUyuHPAwsOPY7eygA1I4_fzuMCvzyFgQh5vxzs-HKhkmfX4wSQWjDmOM
Message-ID: <CAPx+jO8w4cBoG8Unu4fBZi-HZ14t+2gD1PpWc2hbP0yX5pjqmw@mail.gmail.com>
Subject: Re: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22aef8 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=OQqmx2codgoiUXTpA70A:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: twyEnzFBk76x0kK1jefP1Db43Jd1fwrV
X-Proofpoint-GUID: twyEnzFBk76x0kK1jefP1Db43Jd1fwrV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfXy2gbmeVjU37z
 o6pVfOwSgpR3EAvqQ95uL2Ud2LbIHJuC9VgRuTU7jvvAarMCl/Ih1kwC71Q1sF+745cb97gJeqd
 zPsP3yIxhNnBSLxsjeQydP9dcF0O0Rw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2MSBTYWx0ZWRfX171eRKkWHOJO
 JdYf7wfjUqkFhXFmvk5KR4TQdNDmOWDSmJkdOSvsZFMwZRUXxLoIq5RXRKLo6GhmkzP6knTN2sS
 xeuGXzSJYIxoKlSWnZ5mj7NO1xew61pbR99X/3M8OGhNCUh6sZ9GXExBByWJK7Xaowq6+hN1kfS
 zhLh6doQsFzj8iOXB4VHc6cK5clDctiPKYGaXj700O4rn94N6bRm2DW2Xf4bzbO/1J1YCnUlM5T
 5gQZP0of9SUY2RGoL52RItDl3XGGcaW/Kj571I4Py/M9INVe+C/jq6s8R81lN8InHEHoTIM0/Sa
 CYE/irqz/3aavLQoc1C9v9ZXCmP7MhqCraeuS/1rydmB6MJb53O4bid0ONq8Zxqx9rEfSCaXpFs
 bLi+Dk3eRpllMJUtosFVc6LNrzbMnJIUord6opWiG+1qJ59IRfT+JUAVvahxhzgI5b5hYFDJM+R
 yJJq8+IX6EKZwpvExaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160061

On Wed, Dec 9, 2026 at 2:25=E2=80=AFPM Ulf Hansson <ulf.hansson@oss.qualcom=
m.com> wrote:
>
> While working on fine grained sync_state support for genpd I stumbled ove=
r a
> couple of related problems around how the driver core manages the devices=
 and
> the corresponding lists for sync_state. This series addresses there probl=
ems.
>
> More details are available in the commit messages.
>
> Kind regards
> Ulf Hansson
>
>
> Ulf Hansson (2):
>   driver core: Fix race between sync_list flush and driver cleanup
>   driver core: Fix use-after-free for devs in the deferred_sync list
>
>  drivers/base/core.c | 16 +++++++++++++++-
>  1 file changed, 15 insertions(+), 1 deletion(-)
>
> --
> 2.43.0

Danilo, would it be possible to pick this for v7.5? There is no need
to queue this for fixes for v7.4 in my opinion.

Sashiko suggested updating the fixes tag to 26e77708fdc2 ("driver
core: Allow device link operations inside sync_state()"). Feel free to
do that when/if applying.

Kind regards
Uffe
