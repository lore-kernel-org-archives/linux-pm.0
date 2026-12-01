Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148642;
	b=Adt9GuW0LfZGUa0N8DBnhL3rQnOGHQ6x2DZoJ4omzxcrx88anft6xXpouu7mUapPD0Sg
	 0U6cilLX/SGnDWpvKjwsu6OWDHGcUvE6dNidX1qq25lkHyiaseSTznqiXa/nPiWXb9x+r
	 8XBaCfKwRs/5CzckSrGKJfJOeL4xBhiH8eFH+l39NLzolcvdaEVnDzwQ2qGpGJxSBjSua
	 N51ei4g2QllWqpaCC2iGS8giPNf4zEou9w2oLCkjVtPqyskINtJcgI7HKjJWoSHPvkw4l
	 dayi+MCn2PzloF0HubDXAF87b0//Xi4tsWnWhVI7do1lmFasvP+q70MEh3NqZDwceNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148642;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yfw8ccmDR17Cf/Xk/0rkTwdVDA5oUOn35KLYh406xe8=;
	b=hZpakjEktfMfDS9Vb2GcEcLERQ7ouQTq/djTUyeA+6yj19Ce7wWCMvA3ZspQwaPZa5UE
	 Jtatmt7qronX1knbWWbVBoniGXXUG/SoKz/iFmc9+0MZcdtsRZZ+tRWBpS3/65w/fdzz1
	 LzzZXlnkO6V7WS+ZzYJzSiqXDAzJXQBROsAcXDPOk0MWXDmYQLa9mSsMjzSKWOghQZMRO
	 LD1XcKMc3inyUFQEHm/Fv0YB3qJXHwIosG51fsSUzxIii0my+XxiEH9ctLXYMUEZA6OUt
	 IQRZQ1MSPLYn3ahVykkOyuOxcmBN5JPsUwb6vKfjie5sBIcW01g2JPTpnr+jRzVR8kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=In0DGKr4;
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009D0606A329;
	Tue,  1 Dec 2026 18:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 009D0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=In0DGKr4
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id DAA8A20D4CB1;
	Tue,  1 Dec 2026 19:10:32 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id BACE220D4CB6;
	Tue,  1 Dec 2026 19:10:32 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr BACE220D4CB6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796148632;
	bh=Yfw8ccmDR17Cf/Xk/0rkTwdVDA5oUOn35KLYh406xe8=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=In0DGKr4lt2D4HXB1ugHizN0YaevCYwF/kzwqao83EXY//NCIPukTpZrILai9FNUj
	 4GIp+Ia2DpOBwTqs4QL6hMnLTJ9cX3gVlqLqpLgpdcbgZC5+/vBOsD5RDMHYeyZFbj
	 KOHBXT7zvVmMbXBwmKKA9oAb6C0X4EEJ5vmYvMEd3BryNlmPgTzVMNFvyWURPTA763
	 j7P+D7xSxYVdFZdoY8D5BJpWwMU/ERMCmcxogYpUOWaZAvEMdfjMgCBsCD/ptov0Xs
	 TlhCp0L2dpBmMnBx0Z2OPBVd4mWndnYLzNZ34FK0x64ZyLPKsjMyuU6AaktWVK2vuK
	 tuuDK7i+CLrsw==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id dm0j1UrT7ww9; Tue,  1 Dec 2026 19:10:32 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id AC40220D4CB1;
	Tue,  1 Dec 2026 19:10:31 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Anand Moon <linux.amoon@gmail.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	=?UTF-8?q?Radim=20Kr=C4=8Dm=C3=A1=C5=99?= <rkrcmar@ventanamicro.com>,
	Aurelien Jarno <aurelien@aurel32.net>,
	Alex Elder <elder@riscstar.com>,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-pm@vger.kernel.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH v2 3/3] power: reset: Remove SpacemiT P1 reboot driver
Date: Tue,  1 Dec 2026 19:10:00 +0100
Message-ID: <20261201181002.1436387-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261118104935.1716-3-linux.amoon@gmail.com>
References: <20261118104935.1716-1-linux.amoon@gmail.com> <20261118104935.1716-3-linux.amoon@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Anand,

Tested v2 on a Banana Pi BPI-F3, v7.4-rc5, with its vendor OpenSBI
(v1.0.3, SBI 1.0, no SRST extension). With all three patches, reboot
hangs after "reboot: Restarting system" and the board needs a power
cycle: 2/3 has nothing to register and 3/3 removed the only restart
handler. So, as Aurelien said, the P1 driver is still needed as a
fallback on boards with this firmware.

With 1/3 and 2/3 only, reboot works (3/3). Each reboot still warns
"Voluntary context switch within RCU read-side critical section" from
spacemit_p1_restart_handler(); that one is fixed by Troy's "riscv:
disable local interrupts and stop other CPUs before reboot/shutdown"
v5, and with it added 3/3 reboots are clean. The bus reset path changed
by 1/3 was not hit (no stuck bus).
Testing done with the help of Claude (AI assistant).

For 1/3 and 2/3:
Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3

Fr=C3=A9d=C3=A9ric
