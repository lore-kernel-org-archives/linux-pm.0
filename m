Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135835;
	b=Rm3uZN1x4Rk7MGhzZxQoAXPGqVhT/jTKNEc0h8HHnmroeylAa6bdJJtwXuergJT4qY6L
	 5p9wpwP4afmHn2/dQMpNtKVd77bBb/k5oigj2QQxa1kKmWlMgibfn0wOwlKdygcu5S3IF
	 jeSk7CGW/I7KB1X3SMrTspWBg+Xi/GONQlLoJTLVwYsSolM0yXJkjeKz3rQUHITXRj2oC
	 +ltB0IMDwmfqU+zukZkXEhN9Mj+RO2pY2hd65H8vRbGi7giw5K/KA2/oSYHlwzqCzee+e
	 WEHQ4PSnRuXpbGLsoEXemLu/TLYo+Vj7sgXGoUF2t7TyxYEpBWu24UWkKMpzDiOdocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135835;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=7LJQwvNslY6yEZUbnOk/sLxeUkklicwsPfc6fGpVRBs=;
	b=HQ64wuBX0TPA68FRv2HDj7xwlNQkqqX3vF2yIgh2wJV/uuOGl06rYsDodtR+u+MLxQsM
	 PgyPWWgT5wNzUPlyQRd+Et2nne7OIdNuSPECt6rl/B1956OfS6trJZBYBvhJ1/KdZkh0E
	 2WSTRXi5XI0B4iPvPNmxHZAg7K9xYVkZeWc7RuemQz4r4iqenlstEgJrczwGRWOXLajKh
	 6/fzFDgIZk97FNGUsROOYIi1izGYzV3Shmb+O6PTx4qJWXvCy+AecLdATVYTlr41eDFVP
	 0N17ZZriVQF+xvIxX2sxpz2Kl5cESBx34R3CSR0XgoQ+Y0zXJWvLdVv+zqKypQbXDtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XizkJ5AH;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1753606A334
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 14:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1753606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=w_armin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=XizkJ5AH
DKIM2-Signature:  i=1; m=1; t=1796135832;
 mf=PFdfQXJtaW5AZ214LmRlPg==;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:TZnIE6w9U2GD509oHZTJMtivoyXi
   Odhj0FAIcmSwp7tDW/O8rLKAdM6UOaSmaajj9UoVR2MkYBIOBVUMg78/3ja32DKI878WiCb9cSL
   ZDAGaznpetPuM45xT8bPG61dqoO2/6SpPJavvxIEdZlo3LwniapboULsbgNN/nVbYwBlj1u2Y8G
   9ATVCaJWIs5xgrokClajCriyNBBVeHoaCbgdy531Q6GUWR/h17q64/z8vbdzIp5ixYVSEZU/a5T
   FLRB80PzX+tFTFB7XyVLXfuxtL6QCe24b/PVMAZ/6OXfxOx1gzbT6fPZ716MVJnYfqICvJvmuVH
   laj6Dbup21RmIQ==;
Message-Instance:  m=1;
 h=sha256:
   0yVOVaYOdEsezMKdo7qhm5IORhGP6pWgSke4Q03rgF0=:
   a9BrJRJcWZbHl/z7io3b/imkYHfn4poFJVC9NQUrZQM=,
  sha512:
   infCQZTHaKQvxi4nLgfhzwjH0acvzHxsjVRBk3WB+bA9qfT8AfkT4sX1ga345Rw4g8CtcVoDGk/Np2gAxxwkIw==:
   T+ibvRJfxOKsvgsImYTinT5ZlK8KyZnCsF3Y2r28D0jFIGZ26rS2zPvPjfRyyaDRBJ/KtYer1W6SLrVhzaeTEQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796135829; x=1796740629; i=w_armin@gmx.de;
	bh=7LJQwvNslY6yEZUbnOk/sLxeUkklicwsPfc6fGpVRBs=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=XizkJ5AHQ74dsfxMuRKPdDz8/X2vTaeu3+WU6a3WO2V5jENnc1zYuD18jT6mMYHz
	 LGWnVgTX9Q9gvqXa2/vLtHkeYMVrk8g5eNTN5OZdFyL5xgI8JTDimOIs4VlqDnKr8
	 CzhUzBa+LZN3201CMi9Vx0CmbQOozMuBF3N1QxNznNPEZeUB602TWbvGwCYX04JPy
	 LIrMeHGMFkayFpwehadS9rV5jPmcYO+IuJT+kIY+5qtx0JsmxCxVW++GOuEIx7xxc
	 adikHHuwm+SxZGmSbvP5sxmsn+moc5IUngv+bIN4gLRdMWXJ6/lD/jq+4QHmPw0i2
	 4cF8UcCMT65duGf6hw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MzyuS-1yRj7L07yo-016zdz; Tue, 01
 Dec 2026 15:37:09 +0100
From: Armin Wolf <W_Armin@gmx.de>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bifangknt@qq.com,
	nicokessler@icloud.com,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	wse@tuxedocomputers.com
Subject: [PATCH v3 5/9] platform/x86: uniwill-laptop: Expose raw battery capacity to userspace
Date: Tue,  1 Dec 2026 15:34:41 +0100
Message-ID: <20261201143645.312632-6-W_Armin@gmx.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201143645.312632-1-W_Armin@gmx.de>
References: <20261201143645.312632-1-W_Armin@gmx.de>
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
X-Provags-ID: V03:K1:brcdXDltNBf8tfNLL/BGw8HVRS80CZ2VM8Uqlo3aDk6mpcpz55h
 Z9937D2fgRPLJpnNbGnAv4iFjEKN5ivmOK9hbCduFycOkwac18uH13DWk8YdRRy00wWo2Jt
 MR/7VM+gRWEZBWywwEptrl/T5oD/SVa0rDnhBR86DbBEGgJ4ISVzMduL/6cN0WH7q9nJ6Y5
 qsuoj2lDVyXkaf8YrikLQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:HInee6WIyKE=;XW/SqhN/c1d8fRGGTNUz9PdC5NA
 wEJ9VLSRC2F6BRlD/WM8dPgcROb2zzBlHRe87heu5kP+p4l5xvPzy4Kqv3cK5nyqxSl2ArVnd
 dwCMUE5LobRwtfcGtv0ZXYplua9GTYj9unCt4/hbiFMVrQylc+DEAgtGI5NBEAYOuQ5JwSvyc
 fsvurVw0ozYdDmxeVmAYWDIoVTQe2ARdgTdyAALYnTF8O5JngbFNs8PZ1UFfBmcA6sYYO5/gk
 8+ujUpJxtRUch9fVMpFyv8TtdNZ63zlAFHu7FUO8A28qEuBIWK7+Ec0v0rnLivFS1Dt0G3rw7
 tFwnoz59EhTmg42IUR5x9KidbFxN8a9rO1ooPFdPd+DToYX9aMnQZRLGIPUXTer87gh3bjtkw
 uwV3dYADzvPxXf8BiZnKf1OQSjxsPSn3hotijgHJrOD5mEN/o/3K8CheCMdX8VO7tXzQmQfAT
 lszpd99oepprKXbi0e+LQWuv07/QUiWaLiVZGWB6+soeg9YctKklG5n+Q2jwVbBn/6gUJl6sZ
 vLPeaBf4XFG03rSwzEbstoZnl+u/SxESN7UlSwbkMrBmrjsRTBSRCXexnIhhPUGSJrAhunoI/
 +hSipJbRrGlHQWX+jSxWA0L2KfM4pbrkjOLcyvA+q+Cn3TwKUocSNZLDLlwd8FHadbqBBb6jF
 rOJPmDABMi0aJlpJ31Q6N4FP0KjH/O9o0yZ7jRebirgyNShwrq2cRlecKS/Tq0ETmp3gh7GCJ
 ujYdkUUGe3nWL4MuZtgvc25O0yXEhqRhomRmVMejUHaVFbmN6e0quNSWIuZhuB1BwG0bFXxsY
 S0QFnUFg7jVbXSf/0fC3eNQ/FDhyrqE0A9euAdxI+qU/aCS3Uamtttgv3B4kqgugq8VcyOxMl
 XTufGl9Upc8rCjenqcPXbAXkdBccecIjiGDXZc2lM/sFy1yqyccqu91Mc/aISMhaRAItfTY6S
 deE8nHgEVJj9pdNBR+VZvVKfMmzpNYD3pV/wpTnuYCRiwRSVNG/1vmT6fdjJ9oeB9WjPoi9oP
 VFCdzSUNwEgpZfmfyEJhCrxNqluQgj9Q9QDc+paLfhwi7EaaViCpQbKI6qw9zgO5AiQNdGAjv
 yrnYd4ZPgXIU/zvY2GzNWdWEIPb2n5QrTqtcFJwD778KAhZ6C8l3ZqqQhUi47gCkCZDz2D9X5
 9UGHYc03Jz+/8saRsQoiUVjqQxXf9aNpRHfvsIWZmVhxGOiOsdUqCn+7yPMGHno7ky15SXd3P
 6SeVg7YNCizDMXLRrqKnNVNEXPeU/m96MfTI6CRAgqIeH4BUs5fove3bb92dC8KmwGvoH/c7N
 zt60uNJgWJXg5QTlegzA4+enTBoQ7wqsk5JJkGB6I4awNJnUMrB9ZFyuE+ZLarnijzdUNi71X
 7Qpm68Xk6pTAWWmCOHXC4i8KBFKz3yQ7poEbNvMcumFh1DnOS9Nfld8vgD8TnlapfQ2Eex9Sv
 07nRAAYlM4C2S11r20qQhAzuuzoL2Ty2bQ6Y7FxemXakanKGSM5h/tRpCyaAU4OrwZl7If6QM
 Lv4oSvk19X735W3zT1ZSsHWuTcF0bAZD2RBrQNVfaNsouxHVxbtBgk6j/hCg/p3Gx5a4Nqwr4
 VOnzicrsFzNG90c1R9OdXjS/sRdUmNSueRO8YKe/9DQzuW/6Mcs0VRlZWFjqupUnLpN1B2HNi
 1xVhKWlPFcHK67dQagNo5Amje9Jb7aMOXZeqdF+xeZoES8Tq3q5AU9km/DJ0Biq/himmSkn7P
 7sxeCusOpEMuqh+apaPBxiLf3qdG3jHIjNt0awTY6W5Rla4HxvDLcSpqYkA6gbtr2aZs69+eo
 BdCtYM8zrBJFzH7uLtgbCW/n++WkLyqgn3omJp6u0l9FckzdOAuiaGJXwZ7m1MiXbwvgdoRDF
 V6+j06qHh/5MqqbArCUAlOS0Ef5SqVIgdv3ooUOtExe6aH76JiBo8oecTOozSlO9sMuJAffnP
 2uj87R/ynCA8DaIzRR6vnMW7yPY1cQdq77OxDwZ/2elIrv54pmXxYpICD4IhWIi7t9hCFXFN1
 kIa957f2cI+zXRWXPVXMDUnxVhfE0QyJ2ea13Q1E4Q1+ofn31s4uomgxAyhkxuahBcno1QW0S
 /sYepfNW4cEQ8knrTlvn8ST150iA5Jx1mpmZtt9jjA5ZGRaZSmwcWPa1zcIhpUJ1Ar5nHLqtx
 XYfwnrfhq7SBpQVPw8IHTjUurQoZo5SSTh6wD1WGh5S0ICFi2NcUKcnTiqxSzpmbWoUa8cVfc
 CikTvVG30soM+iBBd2MG6MOAjKiI8wMiKMOVXyFSo64bnTuWHyGKpymxoWhjRpnVUiSTyIvly
 /PeG3lGTOrUajdD6B9BjsQkNvZrtKt/6B5Po5kva5kl9H3NUr06nT+zya7hVXWjmjXm7Av1e5
 Pt6nDtLUXm3+DL2yJOCI7FHPFdZYg/lB9xgaZMODvtWz06tKwVZCVVujJ72zhtl0+8sF/taY/
 3Xi9oWDfN35fQN44Qqew2ajPbWY6WTK7Sgy4ICdfj8mPSb6xd3CWnVi0TCjE6aQ5icmt6AoQT
 vZDrLG8CKvYENGUE6ArCBYMRRhz9jnt9MtxfV5L4ie9geFn2aqMpKTzXOvBcppQpnxI4qW3vJ
 aFAPIaBFLHMOZ5S9FF0WqzEOi2XaTrCumsMikVOF5f8CGRXvT2kInUVUYAh9pIuPX0bKEmW8t
 RVD7Y49tTl2ySatbEfTXtjMv2H+VY+iUrEBJwvhuV0ZPSnzUIrppIuaDYgKIGR9/ep21qdrm+
 iC3GtVuMgY7M0TCDdqCene2OPNHVkOIS/1v/USmBr7g1cL7TrAhTAEJCVOfTm1WGnTAorlAGX
 25gNOza6EgiKB7fvzJ/3GZ433ydws/GrA0ha3AomsszUEuon4D18HS4XnUTJQpGXEA3I67L0q
 0QMgwN70o4IWdYn0pmcHu2Lg9IwqHgjKQurvwsfy4E+PAOyT7YZKFa2bucyeNknhLQTNAkzB0
 fvX+ciil3FSzdFyBQ72yXBX5BUCeARxKg9Vwbl+/nZi3V0L20yGB9pwdHb4/D7qcjJtgHof0f
 3uWr6g7sWJ1DQa69rcTOGYkHJcdlB1ofjOhJMMJHEj0rPbzzVpmWo9jz3hL6X5NlvptH779Hh
 msIstz5bSl1d+cbqJicv6dW2Jv5Zc5P/bKAFFKoSQPXmgsPAmfFWzzuvhE0AQ09h+b9YG0Ito
 riRWDjn8QAESwBgT6bQPB42zEfHSfscE4AJ+XQwiVHCX3WQZ+vv4Tu2gyWhvmm/pQyeT8uy0S
 G4nomSjfnH/jsvGc5a+AEkjl4ZTvimA6qnVv7V7+bqkwOoArsJnVa9EcLwQ9XDPKEtxixpGUF
 s4+E+eeWLmMA580j472UrEW5sllcU5D+fPFsYBZTQ2yda/iRlHCTuFwZZkaPTTn8XD8G6pKuU
 6LVlGFT6jlXJeYhu+sSspbMFbN9NLYcBL6LBzVye2TTxDu2qeY+FGaHuj5OfCKFhCZbVgmmu2
 m1r6eRgT2EJ96eV1zhJ16IWp6O6reW7i+989S2fXR5ZGCs4ePaNkSNXBA1zjW8xqsxwGgZkY5
 Sn+K0ZaMFD3jlmbKR9PstXlYO5Ye3Qxd02blesga1ZZ8kI28Fof71EA4RWoMs4/lTIWLdON9y
 rMbrfeB0AcSujRft4tQUjOdaaOXeMbeOEaF6L7Z4yIJeqDlnakbG1ottDhg369EBjn3HA8B6g
 9rynAhkKg3+KzuAlU/aL3pLHhXhPKBvZHK3zgf2VX0gYfQ809ErKreHziIHCwi4WCYKIhGFY2
 mSO2kCVtG7zQ7k/1qRTkCOYLaEkHYv44bQMb8u/WjgZFYuoTFoUesHTFDydT3icWbI+K5jCob
 EAGem0qym6H9+apxD1z+1VOjG/fJ2q+yaxHfnc7t6SkmucLe1eKF6fGoKid3y7GRR2UJ8c4F2
 k4jJVHiltVhX2+ppBHwGyt60oz3TBQiUce15IEH1W5lJn7xJ2CbwLnwv1pko40wNYppXGtVLK
 S71/5715FjjxClhJH8cwA8xVHzPLu286Knon3InaacEr4RGtNctEcfw6F9Yejtgzoq4Kflgdm
 QVqzjP8qev9cB/t2XPnOh8vSh4FR6JNQpQ1RzoIO8A4kAIRSk27HFFZptYgD6AwsuQ8TzerO8
 4aRdjDW95B7bxtHT3PHAjvUFObzqm8EenO8jxa3mjt5XN+Lp61Al15p6Mud9htX4VjU8wFKNU
 DPOx6RfRhIyAmbbaYaJNmWan+Fy/x6Ya/UInhkvcVqXccCDO2FMigYEmK3gnoV5jx7UPQxL7H
 4N+Uol9SMxRDCMPFF7jg8ZPtjodNOYHmCK2WKvA37juJ7vwWRDHvfNdqmpzuR2oxeI3j8lGbJ
 JzXt1hYMoUTFd/ukeEjAI0PL533be/VzZHqiUchd5XaaJ83mGqofIWEnv4llY9WB4WPuo3BGo
 64Amnbors+EyfJvvjinNSVLUb/tfIeSZuCYu3pF6kJPBiMJnVefNtvqmDPSJgmPyiTUiVc9VW
 +r4s8Yx5TjCWTUuYydVwBvtukasZBY8etvX7WPyd0+eQFYLfwIOe0q1XonCkI/T5ToEt9TwQH
 2w0c7KqVkJ4RbmogStME06g+A5TRWtZArQ7yHYU1e2ECpehStI0bNeMRhTv9uhwvp0KTO+SWr
 hYCyubLjMH/hqK3uIyk4Wdri0Rr+XfaB6xdZPKWZhfFKdELjq7HyV8CNgMtoP+vTjQ+EhJ9EV
 Q3MRTEpbShDmnEdANvHcvxW+u1qfbZdv3l7RU5KL4x8KvU1JFLxHmxMoiNxC1yhC99AEIJMjm
 elUszTt3ZM5VH6rMEZ6sKRMbZ5aq73QVMRzvreRJSKAjB3eoPGaIg84Wr7JhWbnpH3Tv46CWx
 IpNA8N4a0AF15N++LXsovpK0SjRxVW2u61a3ng2vNheTb765V1di0awVBjNd1wHzi1QPRxY/7
 9az4Ah429twFtazQ5dR/b2riOxL4KUHGlGCByQuNefFdHwYVMkdNgZxfOIxpl6k05BZxh2MVh
 /CkpEiUbmIwtJcKXnxvuHjdnYAzW5nHdih7k07t21zKT3x1W7lj73RgRDXeuS4Lr4xQoSQcMM
 jLNoNHtCBjRLz/IABywjTfQo+lON2/Iv3rDoQNKoz7pRbHBIxaJ7o7Z75JSvT3SqaD8dJmgii
 AhJO0B0snBMyYnQcF7D8Wtm1Pg66VL47ar57B32RYhz01QYEDRRgBfj/1Iu8IGYdN9B1QJIF5
 nZ6m8bX70oTiJusVDsWfRHAsc9ubK7m2lgEu60D3sN4hg7VG+pD4utvUzEuj9mY8zo20q3IMW
 ae5MJJRQvxYBOWcpH5+rupjv0lz/cBU8+onCV3hnWzjjbZtEEr5L9wMPQioin/Cg3ul9pb8jo
 UOgK/9Yyk6UVhOMwPV6BYbnC/yQAUPi3/QrFqPzrPWvdsQuw4lKjaW4dZgsuUhyGkCL1k0lH+
 XP7WBEL4BHoWS7rC/uMQsLimMNqnD3PWGaxUYbQr8K2M/zxenEPamMqyxu3ZODuBDQb/v+msD
 2Ph+lQbp8e9R1GnnOy9wyIKWp9SEaeK6aZo07HuDldKpHy6LHl232hx1+cvmv5L7aCCaHfgl5
 8krV+cWRicbUTrJ413wxqxUisYrUEeGaTIi76CBHJIdQd//ZhScgsxD/P2N04xjEQv3uLNZrJ
 YSyOVicVR7RqiEL7AfisRiH6iWHiaClkEYSIpzsYOUZrnkBSGbvZ1E/MLxruhsztq1uMFsE2e
 AOHVJxhQo7ManNFK/CDBmgIN9W1PtILXOfJKs7qPkEHOC7+kV3ozEJo6WDwj1AbWwFSVfIEqO
 o2bUeRW6NWRNVRKabOjspZeUoufxal9rUO6yUOuwa5o311/yqfIZymo2Teco3HR+0YLySCfUf
 3+Xg9XuWMjHYY29Ay/wo5kaIAU+WMfxhF11jwPkabJGtfTUgGpMuCPUPkUvuKUDXk/g5yksPo
 j0d1hPy0uZMOYbmIg8qxW+nDimpGimr02fvU3dwpzl/VaGAI89pOnea2DpH6lIce/gHo9Jz3P
 6GC83lO3rk8uzsvIKAwbDGWsCsnjyO7kzTibGidImXMpiLFTLnQe98APvEZOhXkIaJ2M3CzEv
 fJk5vt7yAUy6wefu9YVxY+T2wbkWl0+KURtaj0nugk1VXRTotNK6TPeKDZDd9/L5uptmECgyU
 aknzNLtnNhgK+TI9rUZrTGxOUC/gahucDPi+z+37GXj1RRQH8uP57ZvDo68PGIkZnSVKO41TV
 xFbk6gi3hkZIQfBWhoKbj05gd0SzgTWd5M82/DdSQpjXm2sujKIApQPphqwkFhDx6PpJIFjwP
 HWZYwmUXgzM/jbUsaSffdjX7kGa/swHo4W5eeatnpE/wuooBIzTTkrs649+5VY81SJBu/urAE
 /9VoCFIWk411FaUa2R5FqwtzzgRdgtnSjp4fyWrApuQiq2RL808dV/O2P5j37tvHSA9jKL8d4
 xJM0SqGki47e1YoiZa8CAkwApoU7JFW3MuyhwJH2Q1qPy2Rzcv6aVeT/UpRT1y3WSlF3voqvO
 DdFUJfieRVq6hlOG7cixR4y3tkkh8kIakVe/VrQ3KDcUNCjblLkR5aLqQiuxE7kDhQgPSRZcd
 sxarG3x298mAhR7RdJUj/8DceP7kSgjiFiUnviWT5LrFEn+2j4BPdTj7T+LqIFKr8Kw70IvGK
 nmfJSJOMzdybB1+Rv1yomXeIaOD7S+69i9HkKPqTLqPMGEX3aCVQPrCs1dvIYupAA1X9ErlHa
 A6FnFiIRJClga2mPECExUxjwv9hbKGsnW6Og3d4L0FbD0M1ZcQK85DYGiHQQVtC3IvJbForwK
 IrhAG6QKyJw/CCezdXAoQL1nYhvaMd/TlGYhXMRk3rFAFChCrEKzfrdZTgG8DOBE6DpvpINwb
 kt1vNw337VKQ3oXj0vtRLVfcUQ3hq1nKO4w/KkD84zqXFHF3/gvzGr+TtJf2PYzf2DMEtcnbm
 6mNjTcYP09wWyQSfyRURE71wxKS5Mwfq6ayspTW4LyAk9anjQufDdrZcxD5ksdDmsnQsLuz/j
 Gj0MiZCCiACnObDxa2oPkthW9Ex8VqFsOsg1k9YMxVqbyh+s+JoS73jWh+0kBP9k9ubUpaFdG
 jTxTJ1lzzm7uJ8EZY+9lSVmq4YdFMPArIY/TLNw3CV5zHJdaoK+nBUBG8qT9xb58Xu1DWUMkB
 3okXuntTuQr9pSGEcp75bDXqqxw+1a7kpKAtfI8KGnd+yvizNEjPcKc9zi4FFqJXWhKlnTdyZ
 mqI+9fdywhZk=

It turns out that Uniwill will not report the true battery full charge
capacity for the first 64 charge cycles. While this is likely being
done for correctly calibrating the battery, it still prevents custom
diagnostic software from accurately detecting the battery wear.

Fix this by exposing the raw battery full charge capacity to userspace
using a custom sysfs attribute.

Reviewed-by: Ilpo J=C3=A4rvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Armin Wolf <W_Armin@gmx.de>
=2D--
 .../ABI/testing/sysfs-driver-uniwill-laptop   | 11 +++++
 drivers/platform/x86/uniwill/uniwill-acpi.c   | 48 ++++++++++++++++---
 2 files changed, 53 insertions(+), 6 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-uniwill-laptop b/Docum=
entation/ABI/testing/sysfs-driver-uniwill-laptop
index f3060aaf8a76..5f7eccb2d205 100644
=2D-- a/Documentation/ABI/testing/sysfs-driver-uniwill-laptop
+++ b/Documentation/ABI/testing/sysfs-driver-uniwill-laptop
@@ -92,3 +92,14 @@ Description:
 		boot at the same time is not supported.
=20
 		Reading this file returns the current status of the USB powershare func=
tionality.
+
+What:		/sys/class/power_supply/<battery_name>/charge_full_raw
+Date:		December 2026
+KernelVersion:	7.5
+Contact:	Armin Wolf <W_Armin@gmx.de>
+Description:
+		Allows userspace applications to read the raw full charge capacity of t=
he
+		battery. This value might differ from the full chage capacity reported =
by the
+		battery itself, usually caused by postprocessing done inside the ACPI f=
irmware.
+
+		Reading this file returns the raw full charge capacity in =C2=B5Ah of t=
he battery.
diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platfor=
m/x86/uniwill/uniwill-acpi.c
index 179588ccd739..a38f68ed6098 100644
=2D-- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -395,6 +395,7 @@ struct uniwill_data {
 	enum power_supply_property extension_props[3];
 	struct power_supply_ext standard_extension;
 	struct power_supply_ext cycle_count_extension;
+	struct device_attribute charge_full_raw_attr;
 	bool last_fn_lock_state;
 	bool last_super_key_enable_state;
 	bool last_touchpad_toggle_enable_state;
@@ -635,6 +636,8 @@ static bool uniwill_writeable_reg(struct device *dev, =
unsigned int reg)
 static bool uniwill_readable_reg(struct device *dev, unsigned int reg)
 {
 	switch (reg) {
+	case EC_ADDR_BAT_FULL_CAPACITY_1:
+	case EC_ADDR_BAT_FULL_CAPACITY_2:
 	case EC_ADDR_CPU_TEMP:
 	case EC_ADDR_GPU_TEMP:
 	case EC_ADDR_MAIN_FAN_RPM_1:
@@ -684,6 +687,8 @@ static bool uniwill_readable_reg(struct device *dev, u=
nsigned int reg)
 static bool uniwill_volatile_reg(struct device *dev, unsigned int reg)
 {
 	switch (reg) {
+	case EC_ADDR_BAT_FULL_CAPACITY_1:
+	case EC_ADDR_BAT_FULL_CAPACITY_2:
 	case EC_ADDR_CPU_TEMP:
 	case EC_ADDR_GPU_TEMP:
 	case EC_ADDR_MAIN_FAN_RPM_1:
@@ -1932,6 +1937,21 @@ static int uniwill_kbd_led_init(struct uniwill_data=
 *data)
 	return uniwill_rgb_kbd_led_init(data);
 }
=20
+static ssize_t charge_full_raw_show(struct device *dev, const struct devi=
ce_attribute *attr,
+				    char *buf)
+{
+	const struct uniwill_data *data =3D container_of_const(attr, struct uniw=
ill_data,
+							     charge_full_raw_attr);
+	__le16 value;
+	int ret;
+
+	ret =3D regmap_bulk_read(data->regmap, EC_ADDR_BAT_FULL_CAPACITY_1, &val=
ue, sizeof(value));
+	if (ret < 0)
+		return ret;
+
+	return sysfs_emit(buf, "%u\n", le16_to_cpu(value) * 1000);
+}
+
 static unsigned int uniwill_sanitize_battery_threshold(unsigned int value=
)
 {
 	/* 0 means "charging threshold not active" */
@@ -2120,23 +2140,33 @@ static int uniwill_add_battery(struct power_supply=
 *battery, struct acpi_battery
 	if (!entry)
 		return -ENOMEM;
=20
+	ret =3D device_create_file(&battery->dev, &data->charge_full_raw_attr);
+	if (ret < 0)
+		goto err_free;
+
 	if (power_supply_has_property_direct(battery, POWER_SUPPLY_PROP_CYCLE_CO=
UNT))
 		ext =3D &data->standard_extension;
 	else
 		ext =3D &data->cycle_count_extension;
=20
 	ret =3D power_supply_register_extension(battery, ext, data->dev, data);
-	if (ret < 0) {
-		kfree(entry);
-		return ret;
-	}
-
-	guard(mutex)(&data->battery_lock);
+	if (ret < 0)
+		goto err_remove;
=20
 	entry->battery =3D battery;
+	mutex_lock(&data->battery_lock);
 	list_add(&entry->head, &data->batteries);
+	mutex_unlock(&data->battery_lock);
=20
 	return 0;
+
+err_remove:
+	device_remove_file(&battery->dev, &data->charge_full_raw_attr);
+
+err_free:
+	kfree(entry);
+
+	return ret;
 }
=20
 static int uniwill_remove_battery(struct power_supply *battery, struct ac=
pi_battery_hook *hook)
@@ -2155,6 +2185,7 @@ static int uniwill_remove_battery(struct power_suppl=
y *battery, struct acpi_batt
 		}
 	}
=20
+	device_remove_file(&battery->dev, &data->charge_full_raw_attr);
 	if (power_supply_has_property_direct(battery, POWER_SUPPLY_PROP_CYCLE_CO=
UNT))
 		ext =3D &data->standard_extension;
 	else
@@ -2239,6 +2270,11 @@ static int uniwill_battery_init(struct uniwill_data=
 *data)
 	data->hook.add_battery =3D uniwill_add_battery;
 	data->hook.remove_battery =3D uniwill_remove_battery;
=20
+	sysfs_attr_init(&data->charge_full_raw_attr.attr);
+	data->charge_full_raw_attr.attr.name =3D "charge_full_raw";
+	data->charge_full_raw_attr.attr.mode =3D 0444;
+	data->charge_full_raw_attr.show_const =3D charge_full_raw_show;
+
 	return devm_battery_hook_register(data->dev, &data->hook);
 }
=20
=2D-=20
2.56.1

