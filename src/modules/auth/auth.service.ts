import { Injectable } from '@nestjs/common';
import { PrismaService } from '../prisma/prisma.service';
import { Tenant } from '../../../generated/prisma/client';

@Injectable()
export class AuthService {
  constructor(readonly prisma: PrismaService) {}

  async validateUser(email: string, password: string): Promise<Tenant | null> {
    const user = await this.prisma.tenant.findUnique({
      where: { email },
    });
    if (user && user.password === password) {
      return user;
    }
    return null;
  }
}
