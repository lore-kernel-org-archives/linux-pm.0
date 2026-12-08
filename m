Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.85.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763116;
	b=N6M1LiByX3ujcf4Jn26JSBN7sFIXHkfWzkr0x8npzKG6O59VTt6+pC902mUNylliV/3e
	 7mG2QBiccTMTSL2nd8LeRJZxfkVnNj10lnZwPCHSmfrgMBlgirbM5u7dCMi5iJpxWOikN
	 2OJFXN2QRGokqDiQ2QT7mPPO2HLxMiqEs80fSEXG+H83F/eERPFLoB5OoQoO+UStfMnHQ
	 QG8z5aI6MAknhYzFD/HREy+dDE44X86+QVcn67LRtfyxIWFzImJ8A02RcqjORfavTBTf4
	 jAWzbQEZEJNkwBRDaf7qJ1cSQ3JEQXRZ/s2XjamdqyRkWVc/odjtECWwX1cVKMUZppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763116;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:X-Report-Abuse:
	 Feedback-ID:X-smtpcorp-track;
	bh=275HUaa+4cpCk7PO96L+w9/qvXToexCvRJ94lWyTsGk=;
	b=b2vOb/y7sSpVRxExjF4GAxKDqcLErwsBa7RLeBQmw0dVMEOjAg0Z4S9aXPzN8GxPX9vk
	 HY7PmTNAt5WcfJYbtvPz3gGiRd3gcV/twTLDtQNgzWcUoU6zS87By6JbZMiE+7HNkNt6K
	 6FltH8CNRMJ7Has33zPImaGhYU7RNc8E5NDcpOk7DvMmTowPVrYsbOtGJ3hKszsT7tHNk
	 th9IlIGW/Y0LU5RQGdOY9ZMXjFqRjA5odDatzPVjybGhLlzVyvuyK6cSGcjSgvVb8LE1L
	 LCCR/gu7NJ30e+JEbhoTLaxLwcpjpgHTRUPuadykWi8VFNG2S93DAilJ4lpRoVjEFrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=paulson-ellis.org;
	spf=pass smtp.mailfrom=em992990.paulson-ellis.org;
	dkim=pass header.d=paulson-ellis.org header.i=@paulson-ellis.org header.a=rsa-sha256 header.s=s992990 header.b=DqjhSt9J;
	arc=none smtp.remote-ip=158.120.85.99
Received: from e3i355.smtp2go.com (e3i355.smtp2go.com [158.120.85.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19A23606A33C
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 20:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19A23606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=paulson-ellis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em992990.paulson-ellis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paulson-ellis.org header.i=@paulson-ellis.org header.a=rsa-sha256 header.s=s992990 header.b=DqjhSt9J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=paulson-ellis.org; i=@paulson-ellis.org; q=dns/txt; s=s992990;
 t=1796763107; h=from : subject : to : message-id : date :
 list-unsubscribe : list-unsubscribe-post;
 bh=275HUaa+4cpCk7PO96L+w9/qvXToexCvRJ94lWyTsGk=;
 b=DqjhSt9JcL8JwWC+RDj199dLOLiEJuHs4POU1glG2coo+VPpZYMMCKOiTnNpCiV4Weiww
 y1FPeqzmW6z4fa71MLkJri5INbLv4t25i0Vg176xGcayCrRzExlarpTlYfnAjtzbOtapinF
 OZcDEph8hwQaugxihWkykcjReNyQ9KkCrIjly2PBPbYfULXFhIklYJS7Q0Vek3p5xklhdMt
 kU0KaObaZxwFkLY87HrhuijnVJQkjCOmCTLDUMsjOQu7IOMGJpvwi7AmkbuKPLrMTLKGUam
 L82ITNVyCd8MvVgtsmUQYQ6Xbhv1HnoqxrOat99yCcnjp5EfHDfI1him/K+w==
Received: from [10.133.246.224] (helo=mail-ed1-f51.google.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128:X25519)
	(Exim 4.100.3)
	(envelope-from <chris@paulson-ellis.org>)
	id 1xb2A4-4o5NDgrm80N-edYE
	for linux-pm@vger.kernel.org;
	Tue, 08 Dec 2026 20:51:44 +0000
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so234804a12.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 12:51:44 -0800 (PST)
X-Forwarded-Encrypted:
 i=1; AL+hErGFRYWzvTRdwve9veY2Aa/gObJIU1pFa+h7aZTIya4gwI/kXgrvSINVEIqNPnfpLiDFdZS8ot6o6A==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+JsGk/JrvNl3t4zESBHMFfA+ZkWL71I0SHaXYvFEP4co6qECD
	u0OUaY2qPRu1t7fiRGBcNq/O+8w/cRrPUr5r2qEzmL/3/liUX0otIwQ381EDd84CSCuyKysNybB
	q7ahxuMAMp+5JFC60zvJpkBqOPiEUYBo=
X-Received: by 2002:a05:6402:370f:b0:6bb:b38b:5295 with SMTP id
 4fb4d7f45d1cf-6be65e2a83fmr230033a12.11.1796763103256; Tue, 08 Dec 2026
 12:51:43 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <58e11487-296b-4c95-b2e3-fbe60886a971@intel.com>
 <20261208104208.125856-1-dev@deq.rocks> <CAOo6X3_QfggPnw92NaGGm+bOhTpOkzHpLjqSK3wdEN=FvgxJcg@mail.gmail.com>
 <20261208192546.41b29c47@kait2en-mbp15-1>
In-Reply-To: <20261208192546.41b29c47@kait2en-mbp15-1>
From: Chris Paulson-Ellis <chris@paulson-ellis.org>
Date: Tue, 8 Dec 2026 20:51:32 +0000
X-Gmail-Original-Message-ID: <CAOo6X3_5a3FXk_yq7Yk5k12uSrZkb8kV+Qn6JK3oCE6YqEv+gw@mail.gmail.com>
X-Gm-Features: Aa3M54rj3YgdHaZnkyo1L_B9UQUgZziek5SYXw1I5V8g1XtRlXeRMq4yKoAcD-Q
Message-ID: <CAOo6X3_5a3FXk_yq7Yk5k12uSrZkb8kV+Qn6JK3oCE6YqEv+gw@mail.gmail.com>
Subject: Re: [PATCH v2] x86/cache: Restore AP cache state while bringing CPUs
 online on resume
To: =?UTF-8?Q?Andr=C3=A9_Eikmeyer?= <dev@deq.rocks>
Cc: tglx@kernel.org, mingo@redhat.com, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, 
	linux-kernel@vger.kernel.org, rafael@kernel.org, linux-pm@vger.kernel.org, 
	lukas@wunner.de, yu.c.chen@intel.com, Juergen Gross <jgross@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 992990m:992990a9tohFO:992990sIjReWnLp8
X-smtpcorp-track: udh_3aS_r7DB.cQ-5zJjW0Wvz.t-N0WAILw5p

On Tue, 8 Dec 2026 at 18:25, Andr=C3=A9 Eikmeyer <dev@deq.rocks> wrote:
>
> Re changing the MTRRs without disabling the cache. The hotplug path
> disables it.

Yes. The only difference is that as each AP is brought up the CPUs
that are _already_ up don't have their caches disabled and re-enabled
(with no further MTRR changes). You're saying that this is not a
requirement, which sounds right. You're also saying that if it's good
enough for CPU-hotplug, then it's good enough for resume. Fair enough.

> If you are fine with it, could you give your Tested-by?

Tested-by: Chris Paulson-Ellis <chris@paulson-ellis.org>

Regards,
Chris
