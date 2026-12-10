Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930211;
	b=HkI+naqrJFKQEyRBBwpqD7I+oSvQGwSlG4k/bBOSMbqrWTkWmooGLIqWRWSk6qzwFmuD
	 lpr+sWw2LgSqmtL12+eDvwzbu5KZohV+G2WH15/Pp+E9UH4o1lqe5QAQgmtq2ewGGt/x0
	 51oFQHVs6vt7E0YomAS6rfIdrL/iGiiBmwxtIkWexKxNJlGgAdcDu5jUnrTEtBpJ+EdQU
	 HDtGnk9CeGwCA6hQLMKq+9OpBwuOTy6lq7/5n3zL/NvwScRr+AgmCFupDDFr2CorsVsYs
	 5+gFXKjJgpXtw/kAeG08zIBJ0L5y21TAe+9ib2fQ/K6TDaGmkYrC9DpQjR903UkD/TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Message-ID:To:Cc:Subject;
	bh=RLQCNfWknxW8jUhx1ytthH/pacNkOBUhQK2MysLWVJ0=;
	b=AqPXIt11ycqye2UARC0QLh3WXl7rr1CBx69y2GGsa+EBB7S+OE4o55Rk0XauArW0ewlT
	 b8tOQRgkvNyeBb8KDXYDW+EUEROxpn5DW5pKv7dF5Xjb3pOJyr3TAMz8f/TgLoIdMXqY5
	 tMsGSP6CM/3tjpnA2NJrKCx23moRQgsrxblzH5FbvOoNWT8hU93ARFnYl/0pK2G1kZum+
	 HFGye10fcFfq17Te+REO7baom6Aky+3e1PQFe4c2ts1rbASjiNIHil/HCm7+qYWZmHP0R
	 hebvb4j6kNAuDi+K6Nmn3sLnTNwvw0F1C9ximhyY+X3yyALjWOKHrbOBP7myUijX7Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aiWpZzkr;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B653606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 19:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B653606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aiWpZzkr
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so1378005e9.2
        for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:16:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930210; x=1797535010; darn=vger.kernel.org;
        h=subject:cc:to:message-id:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLQCNfWknxW8jUhx1ytthH/pacNkOBUhQK2MysLWVJ0=;
        b=aiWpZzkrqQVX4on257bLlbSB+V0NH2fAWPQRrVnlpmjriP0E1eVp1roS2dJoK9hf0l
         Po4RdOUWmvcYByTL3sFbhG6yqaPhr03oTj1u9vbBeXWMsd7d2ez2uvuu6K7/+0ToO1c5
         CDgMst8BIJke/4avmE/tBkEB5pos6H1CqbhrMxcJzAH0D2CCxeFsqudTb7K257LltIdY
         eAV1RlkJhXhQvx4+3eZq9ByuuoMQprp5avK7SfYGWhd6gzghVtsOffrYlOuFYUO1x4yX
         vh8OIEplDe/ErW6K4qcuYvQiqXvE7meWA3yODunNTEEElhMMyhxSIGjrAQ5H9g2E/arU
         e9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930210; x=1797535010;
        h=subject:cc:to:message-id:date:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLQCNfWknxW8jUhx1ytthH/pacNkOBUhQK2MysLWVJ0=;
        b=gf+xa1ivCdFcoDo7ISPyivHNnrE8PsosXi4yqrs1LQOW0HuICcHfmYVbqbknaF34s6
         SverHDoIell0KaVJoWH9cdGOSUt1+6OuEnv6KYx18IS781esiMk8jNaWhZ3P0eN8Ty9F
         vxkidHFDXsVx3adl4FZD+pp9oFRaWH/OxW3GOAtKW5esUj+2f958nFWuT4yvd2qRkKd1
         jVSigHwdpn0y3E9MxeYEMkpacBdnCoyhWyevN2+SZyzyy56ctBXLaVpJrMtqowndNqbe
         q/Wa07yZm74yzfwNKsmF4F5KWldpU6RERrGOBmvIIgAMfzE648F7kFc8kqicdnoDfZ/c
         YTMQ==
X-Forwarded-Encrypted: i=1; AL+hErGOUSUcnhUjGdtod+DIHpClwIWtJoZzvC0nJ/qj5NB+k4IcBBcXjq5RODrGloR//ddvMpljKUvs8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z99SnrpXbNlEtdl+5ZSCJiJ5ydTEn1FrNEY50gedQ2bcfKjLgPj
	iCM2RRrrnSdp/i6U0/Mcb6uYQ0wzM15azcytXTs1afWSI075C5Os/FZJ
X-Gm-Gg: AZFdTZfqte8WfsBwQfFLxj1aL1kOIQRgAbBuyIVp77rDR6vPRER67FJ2x8njYGM4+qf
	F+J4+4TqN+AALH+jDlQPgxEYhn4+o7Jrg+4ijAAztEpMCSOBh9tnxesP/krmV7arFKdNsYuupcO
	nLTr6MuVD63jORBP+Gfpmm82lYH4Px6XygE0NLAVeJt9M++0DUex0+EU7VH7i+vspSTgIbWE59/
	HCJtdxnQqzMqLzgyEj36RmBLw7CWs1U54q2ai4nzolu8hur/jIVlSX2FNXnGZWHzgnTlXGC3nRC
	ZMFV+UzhwW4G8W5Y49L/CCabEVsaFC+jiOcyNAT4wknTyA7ciEHzYvTgb3f9rGuU4qg600opuMy
	S8vYEewqZSnWxZXmS7lTMcncZ922ZOomVRfkcYWVj3pM8sgHU7txP6AfU7RUHUiah7d6K4qoxqN
	aJMwWJ6wUdr1vNBgN6TPVu1I/Z2ctsF35zmmda0USjvbYQ8da2CSHJ4ttYMDP7gomiLcGYDKZTB
	Cl8V8CISmOV/IqaqF8LPuUZUSYN1gSzTqAVwGjnvLapH1X8U7jTmL0gxtiwPw9vyQ5Q75OlGTlQ
	xw6BlarnzV0bqXTsMavbtSOG
X-Received: by 2002:a05:600c:6994:b0:4bc:26ab:abc9 with SMTP id 5b1f17b1804b1-4bc27a12ee3mr5372995e9.19.1796930209565;
        Thu, 10 Dec 2026 11:16:49 -0800 (PST)
Received: from localhost ([2a0c:5a85:5302:f00:2ddb:3943:d3f6:af13])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc282480b5sm3751575e9.6.2026.12.10.11.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:16:49 -0800 (PST)
From: mqf080@gmail.com
Date: Thu, 10 Dec 2026 20:16:48 +0100
Message-ID: <f8889b684bd17ba939427d1b83861850@gmail.com>
To: linux-input@vger.kernel.org
Cc: platform-driver-x86@vger.kernel.org, linux-pm@vger.kernel.org, mqf080@gmail.com
Subject: [BUG] MECHREVO Yilong15Pro (GM5HG7A): keyboard dead after s2idle
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list

Summary
-------
On the MECHREVO Yilong15Pro Series (GM5HG7A), the internal PS/2 keyboard
is dead after roughly 60% of s2idle resumes (10 of the 16 complete
cycles in the retained journal).

After a failed resume the 8042 KBD port still accepts writes, but nothing
is ever received back: no ACK, no NAK, no scancode.  atkbd's resume
reconnect therefore cannot work, and its commands are discarded silently
because atkbd_connect()/atkbd_reconnect() ignore atkbd_activate()'s
return value and report success.

Re-initialising the controller restores the keyboard within about a
second: the next byte written is ACKed and atkbd re-binds to the new
serio port.  So the keyboard hardware is fine; the path between the
controller and the keyboard is down after S0ix, and the kernel never
restores it, because i8042_pm_resume() does nothing when
pm_resume_via_firmware() is false.

Machine
-------
    DMI: MECHREVO / Yilong15Pro Series GM5HG7A
    BIOS: N.1.09MRO19 (11/19/2024), chassis type 10 (Notebook)
    CPU: AMD Ryzen 7 8845H (Radeon 780M)
    Kernel: 7.3.7-arch1-1 (Arch/EndeavourOS), mem_sleep = s2idle
    Keyboard: AT Translated Set 2 keyboard on isa0060, IRQ 1
    Touchpad: UNIW0001:00 093A:0255 (I2C) - unaffected

Reproduces on a completely stock command line, with no i8042.* or
atkbd.* parameters (2 of 2 such cycles).  Nothing in
/sys/power/suspend_stats reports a failure; the resume "succeeds".

Evidence - the dead window
--------------------------
i8042.debug=1 i8042.unmask_kbd_data=1, one 92 s suspend:

    f6 -> i8042 (kbd-data)        atkbd_cleanup, just before the sleep
    fa <- i8042 (interrupt, 0, 1) last byte ever received
    [ sleep; 92 s wall clock, invisible in dmesg timestamps ]
    ff -> i8042 (kbd-data)        first command after wake
    f5 ->   ed ->   f3 ->   f4 -> all unanswered
    atkbd serio0: keyboard reset failed on isa0060/serio0
    atkbd serio0: Failed to deactivate keyboard on isa0060/serio0
    atkbd serio0: Failed to enable keyboard on isa0060/serio0

Seven writes, zero received bytes.  Retrying the reconnect at +3, +6, +9
and +12 s produces the same silence, so the port does not recover by
itself.  Every command is a single silent timeout (200 ms; 1000 ms for
0xFF), matching ps2_do_sendbyte()'s retry-on-NAK-only loop.

Evidence - the recovery
-----------------------
Unbinding and rebinding the i8042 platform driver at +7 s:

    60 -> i8042 (command) 64 -> i8042 (parameter)
    60 -> i8042 (command) 65 -> i8042 (parameter)
    aa -> i8042 (command) 55 <- i8042 (return)  self-test OK
    serio: i8042 KBD port at 0x60,0x64 irq 1
    fa <- i8042 (interrupt, 0, 1)               <-- ACK
    ff -> fa <-  f5 -> fa <-  ed -> fa <-  f3 -> fa <-  f4 -> fa <-
    input: AT Translated Set 2 keyboard as .../serio1/input18

Everything is ACKed immediately after the controller is re-initialised.
(The re-registered port takes the next serio number; the input node
stays the same, so userspace sees no device change.)

Why the kernel does not recover by itself
-----------------------------------------
1. i8042_pm_suspend()/i8042_pm_resume() deliberately do nothing when
   pm_suspend_via_firmware() is false, i.e. for s2idle.  Whatever the
   firmware left in the controller stays.
2. atkbd_reconnect() ignores atkbd_activate()'s -1 and returns 0, and
   atkbd_connect() does the same, so serio sees a successful reconnect
   and never re-probes.
3. Even if reconnect returned an error, serio_reconnect_port() would
   immediately call serio_disconnect_port() + serio_find_driver(), i.e.
   a fresh atkbd_connect() inside the same broken window.

Proposed fix
------------
Restore the KBD port after s2idle resume - re-write CTR (or run the
controller resume path) - either unconditionally for s2idle, gated on a
"port does not respond" probe, or behind a DMI quirk for this machine.
That is exactly what unbinding/rebinding i8042 does by hand today.

I am happy to test patches, including DMI-quirked variants, and to
provide full traces.

Verified userspace workaround
-----------------------------
A systemd-sleep hook that, after detecting the failed handshake:
  a) retries an in-place reconnect once (works when the port is alive
     and atkbd merely raced the resume), then
  b) unbinds/binds the i8042 platform driver.
Recovery takes ~5-7 s from wake, with no reboot; verified in KDE Plasma
on Wayland over several cycles, including two where the firmware left
the port disabled.

Related observations
--------------------
* The realtime clock and CLOCK_BOOTTIME are not restored on s2idle
  resume on this machine either: a 92 s sleep leaves the clock 92 s
  behind until userspace corrects it.  Probably a separate bug, but it
  makes dmesg timestamps look compressed across suspend.
* This model is already in the amd/pmc spurious_8042 list (commit
  e5f0a698b34e, v6.17) for spurious IRQ1 wakeups; a "Interrupt 1,
  without any data" line appears at every suspend transition here.

Thanks,
Qingfei Meng
