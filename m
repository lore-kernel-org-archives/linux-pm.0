Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797713822;
	b=KoknyO+DRk99O+QPgGKAO7SGCkQDytruOLkX3dJyFo2MIOoX1De0ive7HSMnmywKL/GV
	 7BYybCLMrOg9YxEc7+JkNUxodUo2am/Jgv8b3f0TMUlrayRK+0RkLwi/tGTbofNU2okyt
	 DqsEchGtdYrYeMH8NnTF29fdPvdge0Nkd1J02TKjeZ+PtdSRXal7yY9rFHhUoU0aNIFWr
	 frQPVBxfWL241Xe08pDvK5ly384dSv2XDPYh1FYvLi/8IbvcjZCXPNmQTFv94bAKRj66z
	 gW159ZQbaKezpYruRBXJwxlhbKRE8mN/N+Gyr47lg24vbMLN4RkUcR0V8IW3giWG3yQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xhg6YL7XaHbvecJJswoFEBcbtWkg0Y2fxXY9x2q6x8Y=;
	b=MNn8PVRj/2k3giKnSpAA487C8Qa0W7Zk77tlPsu3N42an/EvQllmAvNYc3CuVNcx3y0T
	 cB4YwBBWiNgZqaawe6246j31nqS6Oee7fwqf6Cv/vgfM+U7staJ+UwLOuInwkwOR7CGkf
	 vsBtDA998A23E2mRiGdm2vhsFva8STA+HuK0AgScMU0/2mrm4ZaWxlrKoYYymdAHTHz87
	 qSVk/IiXaFN6ArDWbmiq8HlEeUKBgT7uFLsjjureyxIp5yqcr4BhrfBM7H+timwp/j+VR
	 onFC8Q+BuHfrmoxNTVu6qACTQIj4H1YjrgR/PxQn/HZoVXKSOOpwClTmdmv8DW55YSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjdcw343;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B658606A332
	for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 20:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B658606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjdcw343
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso3886958a12.1
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 12:57:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797713820; cv=none;
        d=google.com; s=arc-20260327;
        b=DIdbBSTgGCNU1Ib0/6jj8pMr6nQ4VVFeU9Ff+pDL88Rxhe2qzGW7VNbBHkMX6AIXMM
         BVXkA7GLALr8/o5s2OFAB9SywJAZwm+ghu+jlj+YRx/z7l8vKtuiDPoLl8TUhnM2edyB
         zH13RtKgm8x5vVMeRoMaNdoLTIlgfBNrnFgbDjpcUitsVvIJeAcMCcEdYrxPs4QRzTLJ
         P4dcVDxHfb1h30b9KdzbitZpY+8qmbb0w+GurbhJodDLGPCgGazy0+Kk9Z5pHfahlmbI
         OFItIy727uAzj7hZpDBGn6CFi7SQMCH0tPF9yA8XXgWccerSB/CjlR8LS94tcceWaX/L
         iDmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xhg6YL7XaHbvecJJswoFEBcbtWkg0Y2fxXY9x2q6x8Y=;
        fh=X/bEv+X4T/3FwKGezgQ5sHx0PbQn5/cvm4HqZA7MOLQ=;
        b=c6aK9ATReK0KtVuC6J0ugJ7UKSRPE3bcOPuwevXvleEjsOCIX235ZEVR14+UXYV0X/
         9cGS4H+Ixn0K265Ycb/S9wWOiZhvXFOL8XYti+PN2d8u/z160xoKTbHLIKAl6lcP3WnE
         aNCHU1hHA7Oeg+b/PLx05dShvGhbPJed4usFaeWWSwIsoOF1T2uvad8rQ0NRcaz5rDXG
         J+OE5OX2hRhNF1ME0dIxZVn8Fx90HFTWUxdkThP45Me/0yEHtC/m0g6TtScP/aF63LuE
         mGvuy6DmtdKAtXY8e5JzG5TjmPmdEf3iLrjXQJJfEwlpD23xYJGxN2C+hAgsP7y24PVp
         eS/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713820; x=1798318620; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhg6YL7XaHbvecJJswoFEBcbtWkg0Y2fxXY9x2q6x8Y=;
        b=Zjdcw343p8NoaQ9LVLWeqU8DH2qFTGlGM+PvplXCpLjIcLZ/qa9cSuBGuB/elrrVGs
         Q59Sw5xaLb8/woraoki5X8yrikR+Jlh+GMYtIp/z5m759yyidtjoEJHoUOCsDn4oMYzd
         mW2DIfoJDpDYRzJ0HJMFn7UcVqQWRF+qS+m+a/+8Q6kvdnOceX3C3amJRepab5dvNkGw
         H9iErNKY2lVPfDPzOvorgdVAPPZ98CHk3O5g5Mx0iNU4O8lMaK4KBOuSqTBSQc7cCLtA
         oiEJEFA2piwSVILXVt+fgEvp0MGpqxSwVnCSCJUip14zVilm6A+OkfZhQQbAZy8xmShB
         MAMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713820; x=1798318620;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xhg6YL7XaHbvecJJswoFEBcbtWkg0Y2fxXY9x2q6x8Y=;
        b=VS0+uYrnAHYVfWJKvYAvMrWxl+QBYLuu97OAdfOiUl4fv6Hg83xG1AsHuPh9RY2KQc
         JO+G+XHROpzKHTlqAOFhyIPmWxynYcaJdWXclUBiudOcAzUs4mLVNOzmQ6t/IGu6SnAQ
         MxOU5wXDR6kt8eJgk2cFF7TrSCMRK6HNzaVFkmp2HaAvcUdm9d1RQgwPvFxdn82TyvAM
         1QADvAtSbgwKGdLcKMB1gqSgZm9z3doGr79eMEbt+yZAXDtt5UtXGZgVW2K7DHDTXkvP
         s6keUA7/+JR4WQsItYJG7ERVLSCLsf2d5DxjqsA6Y6QYuft/dfh2D8AfAk/9ULrBJ59C
         W0kw==
X-Forwarded-Encrypted: i=1; AL+hErFGZbVMURJN1bMVeRLvZpUuNymJ9pwLsZUkuVADncDqfqgutoJhQFMyGujuDcfRPtyYWwQGpjXLiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGOpvOiLeSlC664lEbnIyGO89Rvl1G7aI9I46+4dVQh9zPDBlxf
	NUcxSnAMVYKSOZ8ajf9b4ufJ9E2CoS+uwF0Cu5w5DVAum9Gq/jPkLF+IC5rx+Nhi7wePUC6a5hg
	HFiib3wCQ3/sDewVIuQPSzWruT0YKWWg=
X-Gm-Gg: AZFdTZfnGU+eMvUOEJoV8AlCIwpu1oKAJid054kP6ShjqMmtIDrkeX6FZI4Ea5Fb2xA
	as1gU1tbIktGkLBAh3cVga5BrJAt9niojVHDE24gfjYALKwdJ4JF62JsSXuP9nxwDLMnBqOQZCO
	evG0hUCNtHTFTnkB/A6c8eY/l/qAgHp3ek/Mt64kXXVdyAazezv5M1R7KnDqYyT+oUO8TsjFtl2
	CAtxTXgcH662lWB77pBd9O2yIKQ76HTWB363QagygbgLQkaIFXePEFCJR65NHaXAN2aX5dlRhKF
	aMwnkeSluC3MLzBC4vT5DM++7bXzer+sUeOFsEyGIm31lqvIMeFYQIHJ4Vt+ETj54tdXaR/9O8S
	xmukjFcrLqvUiiCkTPiRSi6Yb/+3fo9+QmEIKp7ZKkbaIOCeOzBVoO4r1xJFJaK9orIM6oThvTO
	Sz5Pi/1SI0JjwLlbXgF/ODsFqz8/mPIGD297M7zXZx5HD3QazOS0zofWToJRUYVLz0R7pDhb7XY
	WOeD9Q9VcpN7WroejY7ZiuqUgzsp8H72FQAqeoCc7tTdjZvpQLwdKzhXoY=
X-Received: by 2002:a05:6402:1ed6:b0:6cd:f3b2:8e2e with SMTP id
 4fb4d7f45d1cf-6ce64a7f60cmr1197904a12.21.1797713820177; Sat, 19 Dec 2026
 12:57:00 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABtUotOE+6AJpp9ewj3rDWRM=MdHOtcvqAhVmaZ+QAbZK4fSRg@mail.gmail.com>
 <CABtUotOKGaiBUF0NWNL1igWnExLzPOLcCcVhn+uujU7bmxm9Jw@mail.gmail.com>
In-Reply-To: <CABtUotOKGaiBUF0NWNL1igWnExLzPOLcCcVhn+uujU7bmxm9Jw@mail.gmail.com>
From: Marcel Moosbrugger <marcelmoosbrugger@gmail.com>
Date: Sat, 19 Dec 2026 21:56:49 +0100
X-Gm-Features: Aa3M54pgTssF5gqO63HAWWjc9RryCCkDJD9nYAfO4GT9d-WrxaGBVoUGw1vlzpA
Message-ID: <CABtUotPfhVrCsTSax0vNhd9En_XncOmXErbDjDzMJExaqPcovA@mail.gmail.com>
Subject: Re: [BUG] intel_idle: Arrow Lake-H hard freezes, stopped by
 max_cstate=1 but not =2
To: rafael@kernel.org, artem.bityutskiy@linux.intel.com
Cc: lenb@kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Resending as plain text: linux-pm and LKML rejected the first copy
as HTML. Sorry for the duplicate.

Hello,

A follow-up with new data. The crashlogs these freezes leave now decode
to an error in the power management firmware, and the same hang occurs
on Windows.

1. iclg 2.0.0 (github.com/intel/crashlog, released 2026-12-16) decodes
   the Punit crashlog reason field. All eight records from the GU605CW
   triage to

     MCA.BANK4.INTERNAL_UNCLASSIFIED_002H.MSCOD_0096H

   raised either by the compute-die Punit (dcode_mca 0x96) or by the SoC
   Punit (punit_internal_error, pcode_mca 0x96). A Lenovo Yoga Pro 9
   (285H) record gives the same 0x96. An ASUS Vivobook S 14 (225H) gives
   pcode_mca and dcode_mca 0x80, in three records. No core MCA bank is
   collected in any of them. Details in comments 23 and 26 of the bug.

2. It is not Linux-specific. A Yoga Pro 9 on its factory Windows 11
   hangs the same way and logs BERT crashlogs with the same SoC Punit
   reason (0x44) as three of mine [2]. A GU605CW owner on Windows
   reports that disabling CPU idle states stops the hangs [3].

3. The cap holds. This GU605CW: no freeze in more than 800 awake hours
   with max_cstate=1 since 2026-10-25. The ThinkPad: about 1275 h. Two
   more owners (GU605CR, Vivobook) started =1 on 12-14 and 12-19.

4. The rate depends on the kernel. Without the cap, the GU605CR went
   from about one freeze per 20 h on 7.2.15 to one per 5 h on 7.3.6,
   and back after rolling back the kernel and NVIDIA driver together.
   The 225H had 4 in 6 days on 7.3.x.

The questions from my first mail, now with a concrete code:

- What do Pcode/Dcode MCA 0x96 and 0x80 mean on Arrow Lake-H, and is
  this ARL036/ARL037?
- Which firmware has the fix? If none is out yet, would an intel_idle
  quirk for ARROWLAKE_H be acceptable? I can test any patch.

Thanks,
Marcel Moosbrugger

[2] https://github.com/intel/crashlog/issues/122
[3] https://rog-forum.asus.com/t5/gaming-notebooks/modern-standby-freeze-crash-on-asus-zephyrus-g16-285h-rtx-5080/td-p/1142390
