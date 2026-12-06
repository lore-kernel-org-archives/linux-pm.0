Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796518906;
	b=0Im1ownuHo0E9z/xn/clzm0En0NJUXDgBbJKne9R70CkYxjwyv95M5on3pAsoYhYKEq3
	 F0V7DGcsZ6ukUqlfvEdW5PqVDlhrhZrtoiPHAVUzJ6fh2BB9hE77zafg2d9onCA+MbaJW
	 TdGaZ1fqGb6qR5bOcyYd/xLVun4fwzaVa4p6/N+bbysv4F5lqeE1ZCOVn1e9zdtPkLTbe
	 3ABuFuIlf9CYdHpFzJmAWu/oHym4QNg6QzpFiiIPh0oqeFyZ6bBN6vv/dTzEAaBwuh0zs
	 D5nfWw7P7ZOZWaQ44HQkkK6yg+oHvHAEMoFtqKl743KNTnrzvgiNSDzCC8aXrXA4Tjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796518906;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ScCW0uyRBWB9dmiS7JqsNbXzeuqh53MccZC6in8UZnQ=;
	b=p5SHgkn6rLiZfEFJc+BYNDF4ahLNJcCq60rH7EiTqGsvSo02FF8kV2KrPmq45VlsVUBW
	 516lq0qBpMfg1kqIptDhQN+OGapt9IfdPKapAuK9PEi59TIASCU+KpBLG1Qth0gtZ/BK2
	 usX7r7HdvmJ1iTUmE7MBgJYt4CXG5z6WAQo0Zef23z44LWqIL17VEUVR1iJxF+hgsh5VC
	 q3aNRCx9xTtuxwG05gS9q+X5f/chwPYtkkr7bqXIbu/pPdWK8l3sK6Zv+it3Z6CsmWqwh
	 /xqvM98y4lTfmHk6oBuJQ/05ebI/QapfSk0czhvGuOusqVBwcXi/dEE0g6dYNW5Vm3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D566606A322
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 01:01:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A271F1F00A07;
	Sun,  6 Dec 2026 01:01:45 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 0B8B618205E; Sun, 06 Dec 2026 02:01:44 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Sebastian Reichel <sre@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Nikita Shubin <nikita.shubin@maquefel.me>, Arnd Bergmann <arnd@arndb.de>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-pm@vger.kernel.org
In-Reply-To: <20261129-s2p-d72-v1-1-3c6bf692bcd8@mbzuai.ac.ae>
References: <20261129-s2p-d72-v1-1-3c6bf692bcd8@mbzuai.ac.ae>
Subject: Re: [PATCH] power: reset: ep93xx: Use
 devm_register_sys_off_handler(RESTART)
Message-Id: <179651890402.310058.4081020794267051212.b4-ty@b4>
Date: Sun, 06 Dec 2026 02:01:44 +0100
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Sun, 29 Nov 2026 11:28:53 +0400, Arina Kharlamova wrote:
> The driver registers its restart handler but never unregisters it:
> there is no remove callback and the notifier block lives in the
> devm-allocated private data. After the auxiliary device is unbound the
> freed notifier stays on the restart handler list, and the next reboot
> calls into freed memory.
> 
> Use the device-managed registration, which unregisters the handler on
> driver unbind. The priority stays at 128.
> 
> [...]

Applied, thanks!

[1/1] power: reset: ep93xx: Use devm_register_sys_off_handler(RESTART)
      commit: 3f7840f7c6c047db9e3d4fc3b0dbeb5f90700158

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

